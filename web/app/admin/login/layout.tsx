import type { Metadata } from "next";
import type { ReactNode } from "react";

export const metadata: Metadata = {
  title: "GED Prep Admin",
  description: "Sign in to the GED Prep editorial workspace.",
};

export default function AdminLoginLayout({ children }: { children: ReactNode }) {
  return children;
}
