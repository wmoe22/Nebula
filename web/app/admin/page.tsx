import type { Metadata } from "next";
import { SUBJECTS } from "@/lib/gedAdmin";
import editorialMetadata from "./editorial-metadata.json";
import { GedWorkspace } from "./workspace";

export const metadata: Metadata = {
  title: "GED Prep Admin",
  description: "Build and review the GED Prep question bank.",
};

export default function AdminPage() {
  const { skills, references } = editorialMetadata;
  const checklist = SUBJECTS.flatMap((subject) =>
    references[subject].map((reference) => ({
      ...reference,
      subject,
      key: `${subject}.${reference.number}`,
    })),
  );

  return <GedWorkspace skills={skills} references={checklist} />;
}
