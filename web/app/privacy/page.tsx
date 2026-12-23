import { InfoPage, SupportEmail } from "@/components/landing/Site";

export const metadata = {
  title: "Privacy policy | Nebula GED Prep",
  description: "How Nebula GED Prep handles account details, study progress, reminders, and support requests.",
  robots: { index: true, follow: true },
};

export default function Privacy() {
  return (
    <InfoPage title="Privacy policy">
      <p>Updated December 17, 2026</p>
      <h2>Account and sign-in</h2>
      <p>Nebula GED Prep uses your email address and account ID to sign you in, recover your account, and connect you with your study records. Supabase processes sign-in credentials and sends recovery codes.</p>
      <h2>Practice and preferences</h2>
      <p>The app saves answers, scores, and study progress so you can resume practice and review mistakes. It stores data on your device and can send practice records to our servers for online sessions. We use Supabase for database storage.</p>
      <h2>Reminders</h2>
      <p>If you set an exam date or enable reminders, the app uses your choices to schedule notifications on your device. You can turn them off in your phone’s notification settings.</p>
      <h2>Support requests</h2>
      <p>When you email us, we receive your address, message, and any attachments through Gmail. We use them to investigate your issue and reply.</p>
      <h2>Your choices</h2>
      <p>We keep your study history so you can review it while your account is active. To permanently delete your account and study progress, open Profile → Settings → Delete account. For help with deletion, access, or corrections, email <SupportEmail />.</p>
    </InfoPage>
  );
}
