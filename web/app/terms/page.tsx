import { InfoPage, SupportEmail } from "@/components/landing/Site";

export const metadata = {
  title: "Terms of service | Nebula GED Prep",
  description: "Terms for using the Nebula GED Prep app and its study materials.",
  robots: { index: true, follow: true },
};

export default function Terms() {
  return (
    <InfoPage title="Terms of service">
      <p>Updated December 17, 2026</p>
      <h2>Using GED Prep</h2>
      <p>By using Nebula GED Prep, you agree to these terms. Nebula provides independent study materials. Only the official testing service can issue exam scores or credentials. Practice results cannot guarantee a passing score.</p>
      <h2>Your account</h2>
      <p>Use an email address you control. Keep your password and recovery codes private. Contact us if you think someone else has accessed your account.</p>
      <h2>Study materials</h2>
      <p>You may use questions, explanations, and illustrations for personal study. Please ask for permission before republishing or selling them. Do not scrape the question bank, interfere with the service, or access another learner’s records.</p>
      <h2>Changes and availability</h2>
      <p>We may correct questions, update features, or pause online access for maintenance. You can stop using the app at any time and delete your account from Profile → Settings.</p>
      <h2>Questions about these terms?</h2>
      <p>Email <SupportEmail />.</p>
    </InfoPage>
  );
}
