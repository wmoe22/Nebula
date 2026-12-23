import crypto from 'node:crypto';
import fs from 'node:fs/promises';
import path from 'node:path';
import { pathToFileURL, fileURLToPath } from 'node:url';
import puppeteer from 'puppeteer-core';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT_DIR = path.resolve(__dirname, '../..');

const DEFAULT_INPUT = path.join(ROOT_DIR, 'saved');
const DEFAULT_OUTPUT = path.join(ROOT_DIR, 'questionbank', 'jlpt_questions.json');
const CHROME_PATH = process.env.CHROME_PATH || '/usr/bin/google-chrome';

/**
 * Collect unique HTML files from a file or directory, deduplicating by SHA-256.
 */
async function collectUniqueHtmlFiles(targetPath) {
  const stat = await fs.stat(targetPath);
  const candidates = stat.isDirectory()
    ? (await fs.readdir(targetPath))
        .filter((name) => name.toLowerCase().endsWith('.html'))
        .sort()
        .map((name) => path.join(targetPath, name))
    : [targetPath];

  const seenHashes = new Set();
  const uniqueFiles = [];

  for (const filePath of candidates) {
    const content = await fs.readFile(filePath);
    const hash = crypto.createHash('sha256').update(content).digest('hex');
    if (seenHashes.has(hash)) continue;
    seenHashes.add(hash);
    uniqueFiles.push(filePath);
  }
  return uniqueFiles;
}

/**
 * Extract all `.question-container` items and their section/passage/audio context from a loaded page.
 */
async function extractQuestionsFromPage(page) {
  return page.evaluate(() => {
    const cleanWhitespace = (str) => str.replace(/\s+/g, ' ').trim();

    const extractTextVariants = (el) => {
      if (!el) return { plainText: '', annotatedText: '', html: '' };

      const plainClone = el.cloneNode(true);
      plainClone.querySelectorAll('rt, rp').forEach((n) => n.remove());

      const annotatedClone = el.cloneNode(true);
      annotatedClone.querySelectorAll('ruby').forEach((ruby) => {
        const rtTexts = Array.from(ruby.querySelectorAll('rt'))
          .map((rt) => rt.textContent.trim())
          .filter(Boolean);
        const baseClone = ruby.cloneNode(true);
        baseClone.querySelectorAll('rt, rp').forEach((n) => n.remove());
        const base = baseClone.textContent.trim();
        const replacement = rtTexts.length ? `${base}(${rtTexts.join('')})` : base;
        ruby.replaceWith(document.createTextNode(replacement));
      });

      return {
        plainText: cleanWhitespace(plainClone.textContent || ''),
        annotatedText: cleanWhitespace(annotatedClone.textContent || ''),
        html: el.innerHTML.trim(),
      };
    };

    const extractImages = (root) => {
      if (!root) return [];
      return Array.from(root.querySelectorAll('img')).map((img) => ({
        src: img.getAttribute('src') || '',
        alt: img.getAttribute('alt') || '',
      }));
    };

    const containers = Array.from(document.querySelectorAll('.question-container'));
    return containers.map((container) => {
      const reportBtn = container.querySelector('.report-question-btn');
      const id =
        reportBtn?.getAttribute('data-question-id') ||
        container.id.replace(/^question-/, '') ||
        null;
      const title = reportBtn?.getAttribute('data-question-title') || '';
      const category = title.includes(' - ') ? title.split(' - ').pop().trim() : '';

      const orderEl = container.querySelector('.question-order');
      const order = orderEl ? Number(orderEl.textContent.trim()) || orderEl.textContent.trim() : null;

      const subsectionEl = container.closest('.test-subsection');
      const subsectionH3 = subsectionEl?.querySelector(':scope > h3');
      const subsection = subsectionEl
        ? {
            id: subsectionEl.id || null,
            instruction: extractTextVariants(subsectionH3),
          }
        : null;

      const passageGroup = container.closest('.passage-question-group');
      const passageEl = passageGroup?.querySelector('.jlpt-passages');
      const passage = passageEl ? extractTextVariants(passageEl) : null;

      const audioSource = subsectionEl?.querySelector('.audio-player-container audio source');
      const seekBtn = container.querySelector('.seek-audio-button');
      const audio =
        audioSource || seekBtn
          ? {
              src: audioSource?.getAttribute('src') || null,
              startTimeSeconds: seekBtn?.getAttribute('data-start-time')
                ? Number(seekBtn.getAttribute('data-start-time'))
                : null,
            }
          : null;

      const contentEl = container.querySelector('.question-content');
      const imagesEl = container.querySelector('.question-images');

      const choices = Array.from(container.querySelectorAll('.answer-choice')).map((label) => {
        const input = label.querySelector('input[type="radio"], input[type="checkbox"]');
        const orderSpan = label.querySelector('.answer-order');
        const textSpan =
          label.querySelector('.choice-text-furigana') ||
          label.querySelector('.choice-text') ||
          label;
        const textData = extractTextVariants(textSpan);
        return {
          order: orderSpan ? cleanWhitespace(orderSpan.textContent).replace(/\.$/, '') : null,
          value: input?.getAttribute('value') ?? null,
          ...textData,
          images: extractImages(label),
        };
      });

      const optionalBlock = (selector) => {
        const el = container.querySelector(selector);
        const text = cleanWhitespace(el?.textContent || '');
        return text ? extractTextVariants(el) : null;
      };

      return {
        id,
        order,
        title,
        category,
        subsection,
        passage,
        audio,
        question: {
          ...extractTextVariants(contentEl),
          images: extractImages(imagesEl || contentEl),
        },
        choices,
        answer: optionalBlock('.answer-wrapper > .answer'),
        listeningScript: optionalBlock('.listening-script'),
        explanation: optionalBlock('.explanation'),
      };
    });
  });
}

async function main() {
  const inputPath = path.resolve(process.argv[2] || DEFAULT_INPUT);
  const outputPath = path.resolve(process.argv[3] || DEFAULT_OUTPUT);

  const htmlFiles = await collectUniqueHtmlFiles(inputPath);
  if (htmlFiles.length === 0) {
    throw new Error(`No HTML files found at ${inputPath}`);
  }

  const browser = await puppeteer.launch({
    executablePath: CHROME_PATH,
    headless: 'new',
    args: ['--no-sandbox', '--disable-setuid-sandbox'],
  });

  try {
    const page = await browser.newPage();
    await page.setRequestInterception(true);
    page.on('request', (req) => {
      if (req.url().startsWith('file://')) {
        req.continue();
      } else {
        req.abort();
      }
    });

    const sources = [];
    for (const filePath of htmlFiles) {
      await page.goto(pathToFileURL(filePath).href, { waitUntil: 'domcontentloaded' });
      const title = await page.title();
      const questions = await extractQuestionsFromPage(page);
      sources.push({
        file: path.relative(ROOT_DIR, filePath),
        title,
        questionCount: questions.length,
        questions,
      });
    }

    const totalQuestions = sources.reduce((sum, s) => sum + s.questionCount, 0);
    await fs.mkdir(path.dirname(outputPath), { recursive: true });
    await fs.writeFile(
      outputPath,
      JSON.stringify({ scrapedAt: new Date().toISOString(), totalQuestions, sources }, null, 2),
      'utf-8'
    );

    console.log(`Scraped ${totalQuestions} questions from ${sources.length} unique file(s) -> ${outputPath}`);
  } finally {
    await browser.close();
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
