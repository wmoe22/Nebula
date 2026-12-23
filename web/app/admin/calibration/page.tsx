import Link from "next/link";
import { adminSession } from "./session";
import { Review } from "./review";
import type { Entry } from "./model";
import styles from "./review.module.css";

export const metadata = { title: "Blind review · GED Prep" };

async function save(entry: Entry) {
  "use server";
  return (await adminSession()).submit(entry);
}

export default async function CalibrationPage() {
  const session = await adminSession().catch(error => {
    if (error.code === "ENOENT") return null;
    throw error;
  });
  return <main className={styles.page}>
    <div className={styles.frame}>
      <header className={styles.bar}>
        <Link href="/admin">← GED Prep admin</Link>
        <span>Question review</span>
      </header>
      {session ? <Review questions={session.questions} initial={await session.progress()} save={save} />
        : <p>The private question archive is unavailable. Open this page on the local admin server with the study files.</p>}
    </div>
  </main>;
}
