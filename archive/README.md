# JLPT N5 archive

Archived December 13, 2026. The [original README](jlpt/README.md) and standalone files retain their former paths relative to [jlpt/](jlpt/).

| Material | Location |
| --- | --- |
| Books, OCR and practice chunks | [n5books](jlpt/n5books/) and local `jlpt/saved/` |
| Lesson sources | [learn1](jlpt/learn1/), [learn2](jlpt/learn2/) and [extracts](jlpt/extracts/) |
| Vocabulary, grammar, kanji and unit plans | [curriculum](jlpt/curriculum/) |
| Study cards, practice sets and audio manifests | [content](jlpt/content/) |
| Generated tests 1–55, JSON and Markdown | [questionbank/gen](jlpt/questionbank/gen/) |
| Reference questions and listening assets | [questionbank](jlpt/questionbank/) |
| Authoring and validation | [scripts](jlpt/scripts/) and [generation guide](jlpt/questionbank/AGENT_GENERATION_GUIDE.md) |
| Planning, reviews and media guidance | [planning-docs](jlpt/planning-docs/), [review](jlpt/review/) and [docs](jlpt/docs/) |

## Local preservation

The local `jlpt/_local/manifest.json` records the original paths, hashes, symlink targets and previously tracked files. Run `python3 archive/verify.py` from the project root to check the complete local archive. A Git checkout alone excludes private books, saved HTML, generated work, local dependencies and the local snapshot.

The local `jlpt/_local/shared-source.zip` captures the shared project's application source, tests, configuration and migrations at the time of archiving. It includes GED code that shares the same projects. Environment files, installed dependencies, database contents and build output are outside its scope. The mobile JLPT entry point, web admin route, backend and database migrations remain in use at their original paths. The older unrelated `archive/legacy/` stays separate.

To recover a standalone file, copy it from `archive/jlpt/` to the same relative path in a separate checkout. Check for newer files before restoring anything over a working project. For a historical source tree, unpack the shared snapshot into that separate checkout and copy in the standalone paths listed in the manifest. Some historical scripts assume their original root, local dependencies or credentials. Review database targets before running seed scripts.
