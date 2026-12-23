import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";

export async function proxy(request: NextRequest) {
  const host = request.headers.get("host") ?? "";
  const local = !process.env.VERCEL && /^(localhost|127\.0\.0\.1|\[::1\])(:\d+)?$/i.test(host);
  if (request.nextUrl.pathname === "/") {
    if (local && host.endsWith(":3000")) {
      return NextResponse.redirect(new URL("/admin", request.url));
    }
    return NextResponse.next();
  }
  if (!local) return NextResponse.redirect(new URL("/", request.url));

  if (request.nextUrl.pathname === "/admin/login") {
    return NextResponse.next();
  }

  let response = NextResponse.next({ request });
  const redirectToLogin = () => {
    const redirect = NextResponse.redirect(new URL("/admin/login", request.url));
    for (const cookie of response.cookies.getAll()) {
      redirect.cookies.set(cookie);
    }
    redirect.headers.set("Cache-Control", "private, no-store");
    return redirect;
  };

  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;
  if (!url || !key) return redirectToLogin();

  const supabase = createServerClient(url, key, {
    cookieOptions: { secure: request.nextUrl.protocol === "https:" },
    cookies: {
      getAll: () => request.cookies.getAll(),
      setAll(cookies, headers) {
        for (const { name, value } of cookies) request.cookies.set(name, value);
        const updated = NextResponse.next({ request });
        for (const cookie of response.cookies.getAll()) updated.cookies.set(cookie);
        for (const { name, value, options } of cookies) {
          updated.cookies.set(name, value, options);
        }
        for (const [name, value] of Object.entries(headers)) {
          updated.headers.set(name, value);
        }
        response = updated;
      },
    },
  });

  const { data: { user }, error: authError } = await supabase.auth.getUser();
  if (authError || !user) return redirectToLogin();

  const { data: profile, error: profileError } = await supabase
    .from("profiles")
    .select("role")
    .eq("id", user.id)
    .maybeSingle();
  if (profileError || profile?.role !== "admin") return redirectToLogin();

  response.headers.set("Cache-Control", "private, no-store");
  return response;
}

export const config = { matcher: ["/", "/admin/:path*"] };
