import { InfoPage, SupportEmail } from "@/components/landing/Site";

export const metadata = {
  title: "Support | Nebula GED Prep",
  description: "Get help with sign-in, practice questions, and account deletion in Nebula GED Prep.",
  robots: { index: true, follow: true },
};

export default function Support() {
  return (
    <InfoPage title="Support">
      <p>Email <SupportEmail /> for help with GED Prep. Tell us what you were trying to do, what happened, and which phone and app version you use. Leave out passwords and verification codes.</p>
      <h2>How do I get started?</h2>
      <p>Try the sample questions on the website without signing up. To practice in the app, sign in with your Nebula account. Guest access is unavailable.</p>
      <h2>Can’t sign in?</h2>
      <p>Choose “Forgot password?” on the sign-in screen. Enter your account email and select “Send code”. Check your inbox and spam folder, then enter the code in the app to set a new password.</p>
      <h2>Found a problem with a question?</h2>
      <p>Send us the subject, a few words from the question, and what seems wrong with the answer or explanation. If you include a screenshot, crop out personal details.</p>
      <h2>Want to delete your account?</h2>
      <p>Open Profile → Settings → Delete account and confirm. This permanently deletes your account and study progress. If you can’t access the app, email <SupportEmail /> from your account address with the subject “Delete my account”.</p>
    </InfoPage>
  );
}
