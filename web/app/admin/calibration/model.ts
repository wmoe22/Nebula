export const subjects = ["Math", "Science", "Language Arts", "Social Studies"] as const;
export const confidence = ["Guessing", "Somewhat sure", "Confident"] as const;
export const verdicts = ["Accept", "Improve", "Reject", "Unsure"] as const;
export const flags = ["Unclear wording", "Weak choices", "Possible shortcut", "Missing information", "Feels unlike GED", "Seen before"] as const;

export type Question = {
  id: string;
  subject: typeof subjects[number];
  stem: string;
  choices: string[];
};

export type Entry = {
  id: string;
  choice: number | null;
  confidence: typeof confidence[number] | null;
  verdict: typeof verdicts[number];
  flags: (typeof flags[number])[];
  note: string;
  seconds: number;
};

export type Saved = Entry & { submittedAt: string };
export type Result = Saved & { archiveId: string; answer: number; explanation: string; panel: string };
export type Progress = { saved: Saved[]; results: Result[] | null };
