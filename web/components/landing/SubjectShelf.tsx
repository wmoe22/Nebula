import styles from "@/app/landing.module.css";

function CoverArt({ index }: { index: number }) {
  const lines = Array.from({ length: 21 }, (_, i) => i);
  return (
    <svg viewBox="0 0 240 210" fill="none" stroke="currentColor" aria-hidden="true">
      {index === 0 && lines.map(i => (
        <ellipse key={i} cx="120" cy="105" rx="88" ry="34" transform={`rotate(${i * 8.57} 120 105)`} />
      ))}
      {index === 1 && lines.slice(0, 15).map(i => (
        <path key={i} d={`M120 ${180-i*7} Q75 ${145-i*9} 32 ${158-i*9} L32 ${147-i*9} Q75 ${134-i*9} 120 ${173-i*7} Q165 ${134-i*9} 208 ${147-i*9} V${158-i*9} Q165 ${145-i*9} 120 ${180-i*7}Z`} />
      ))}
      {index === 2 && (
        <g transform="rotate(35 120 105)">
          {Array.from({length: 38}, (_, i) => {
            const x = 57 * Math.cos(i * Math.PI / 20);
            const y = i * 5 + 12;
            return <path key={i} d={`M${(120-x).toFixed(3)} ${y}H${(120+x).toFixed(3)}m-2 0a2 2 0 1 0 4 0a2 2 0 1 0 -4 0`} />;
          })}
          <path strokeWidth="3" d="M63 12C63 78 177 46 177 112S63 146 63 212M177 12C177 78 63 46 63 112S177 146 177 212"/>
        </g>
      )}
      {index === 3 && (
        <g transform="rotate(-23 120 105)">
          <circle cx="120" cy="105" r="88" />
          {lines.slice(1, 10).map(i => <ellipse key={i} cx="120" cy="105" rx={(88*Math.sin(i*Math.PI/20)).toFixed(3)} ry="88" />)}
          {lines.slice(1, 20).map(i => {
            const dx = 88 * Math.sin(i * Math.PI / 20);
            return <path key={i} d={`M${(120-dx).toFixed(3)} ${(105+88*Math.cos(i*Math.PI/20)).toFixed(3)}h${(dx*2).toFixed(3)}`} />;
          })}
        </g>
      )}
    </svg>
  );
}

export function SubjectShelf({ subjects, onPick }: {
  subjects: { subject: string; topic: string }[];
  onPick: (index: number) => void;
}) {
  return (
    <section id="subjects" className={styles.library} aria-labelledby="subjects-title">
      <div className={`wrap ${styles.wrap}`}>
        <div className={styles.libraryHeading}>
          <h2 id="subjects-title">Choose a subject.</h2>
          <p>Open a book to try a question in English. You can switch subjects whenever you like.</p>
        </div>
        <div className={styles.shelf}>
          {subjects.map(({ subject, topic }, i) => (
            <a href="#practice" key={subject} className={styles.book} onClick={() => onPick(i)} aria-label={`Practice ${subject} — ${topic}`}>
              <span className={styles.volume}>GED Prep <span>0{i + 1}</span></span>
              <strong>{subject}</strong>
              <CoverArt index={i} />
              <span className={styles.topic}>{topic} <span aria-hidden="true">↘</span></span>
            </a>
          ))}
        </div>
      </div>
    </section>
  );
}
