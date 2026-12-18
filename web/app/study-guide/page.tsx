import Link from "next/link";
import { InfoPage } from "@/components/landing/Site";

export const metadata = {
  title: "A four-day GED study guide | Nebula",
  description: "Try one GED skill a day with short exercises in math, language arts, science and social studies.",
};

export default function StudyGuide() {
  return (
    <InfoPage title="Four days, four skills.">
      <p>Set aside ten minutes each day. Try the exercise first, then open the matching book on the <Link href="/#subjects">subject shelf</Link> to test yourself.</p>
      <h2>Day 1 · Find the cost of one item</h2>
      <p>Six notebooks cost $12. Divide the total cost by the number of notebooks to get $2 per notebook. How much would nine cost? Multiply your unit price by nine to check that you get $18.</p>
      <h2>Day 2 · Connect two ideas</h2>
      <p>Start with “It was raining.” Write one sentence about staying home and another about going outside anyway. Which one follows naturally from the rain? Use “therefore” for that result and “however” for the surprise.</p>
      <h2>Day 3 · Design a fair experiment</h2>
      <p>Imagine testing whether warm water dissolves sugar faster. List three things to keep the same, such as the amount of water, the amount of sugar and how fast you stir. Change only the temperature and time how long the sugar takes to dissolve.</p>
      <h2>Day 4 · Find a firsthand account</h2>
      <p>Compare a letter written by someone at a parade with a textbook chapter about it written years later. The letter is a primary source for what the writer experienced. What might they have missed from where they stood?</p>
      <h2>What should you review next?</h2>
      <p>Pick the skill you found hardest to explain. Try it again tomorrow with a new example. For more math practice, <Link href="/#review">work through a graph in English and Burmese</Link>.</p>
    </InfoPage>
  );
}
