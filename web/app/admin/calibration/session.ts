import { createServerClient } from "@supabase/ssr";
import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { openSession } from "./storage";

export async function adminSession() {
  const jar = await cookies();
  const client = createServerClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!, process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY!,
    { cookies: { getAll: () => jar.getAll(), setAll: () => { /* Proxy refreshes the session. */ } } },
  );
  const { data: { user } } = await client.auth.getUser();
  if (!user) redirect("/admin/login");
  const { data } = await client.from("profiles").select("role").eq("id", user.id).maybeSingle();
  if (data?.role !== "admin") redirect("/admin/login");
  return openSession(user.id);
}
