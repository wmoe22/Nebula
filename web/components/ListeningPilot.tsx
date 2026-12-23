import Image from "next/image";
import { useI18n } from "@/lib/i18n";

// Review copy of Set 46 Q68 with the v1 assets from questionbank/media.
const media = "/admin/listening-pilot/gen-n5-t46-068/v1";
const choices = ["あおい かみ", "しろい ひも", "きいろい ひも", "きいろい かみ"];
const answer = 4;
const transcript = [
  "女の人は何を切りますか。",
  "この黄色い紙を、はさみで切ってください。",
  "はい。",
  "女の人は何を切りますか。",
];

export function ListeningPilot() {
  const { t } = useI18n();
  const labels = t.admin.listeningPilot;

  return (
    <section aria-labelledby="listening-pilot-title" className="mb-4 rounded-xl border border-slate-200 bg-white p-4 sm:p-5">
      <h2 id="listening-pilot-title" className="text-lg font-semibold text-[#102a43]">
        {labels.title}
      </h2>
      <p className="mt-1 text-sm text-slate-600">{labels.item} · {t.admin.draft}</p>
      <div className="mt-4 grid gap-4 lg:grid-cols-2">
        <div className="min-w-0">
          <p lang="ja" className="mb-2 text-sm font-medium text-[#102a43]">1番</p>
          <audio aria-label={labels.audio} className="w-full" controls preload="none" src={`${media}/audio.mp3`}>
            <a href={`${media}/audio.mp3`}>{labels.audio}</a>
          </audio>
          <details className="mt-3 rounded-lg border border-slate-200 p-3 text-sm text-slate-700">
            <summary className="cursor-pointer font-semibold text-[#102a43]">{labels.review}</summary>
            <ul lang="ja" className="mt-3 space-y-1">
              {transcript.map((line, index) => <li key={index}>{line}</li>)}
            </ul>
            <p className="mt-3">
              <strong>{labels.answer}</strong>{" "}
              <span lang="ja">{answer}. {choices[answer - 1]}</span>
            </p>
          </details>
        </div>
        <figure className="min-w-0">
          <Image
            src={`${media}/choices.png`}
            alt={labels.illustration}
            width={720}
            height={480}
            unoptimized
            className="h-auto w-full rounded-lg"
          />
          <ol lang="ja" className="mt-2 grid list-decimal grid-cols-2 gap-x-7 gap-y-1 pl-5 text-sm text-slate-700">
            {choices.map((choice) => <li key={choice}>{choice}</li>)}
          </ol>
        </figure>
      </div>
    </section>
  );
}
