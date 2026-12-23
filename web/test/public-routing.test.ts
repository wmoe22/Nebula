import { NextRequest } from "next/server";
import { afterEach, expect, test, vi } from "vitest";
import { proxy } from "@/proxy";

afterEach(() => vi.unstubAllEnvs());

function visit(host: string, path: string) {
  return proxy(new NextRequest(`https://${host}${path}`, { headers: { host } }));
}

test("local development opens admin and keeps sign-in reachable", async () => {
  vi.stubEnv("VERCEL", undefined);
  expect((await visit("localhost:3000", "/")).headers.get("location")).toMatch(/\/admin$/);
  expect((await visit("localhost:3000", "/admin/login")).status).toBe(200);
  expect((await visit("127.0.0.1:3100", "/")).status).toBe(200);
});

test("public visitors stay on the landing site", async () => {
  const host = "testtake.vercel.app";
  expect((await visit(host, "/")).status).toBe(200);
  for (const path of ["/admin", "/admin/login", "/admin/calibration"]) {
    expect((await visit(host, path)).headers.get("location")).toBe(`https://${host}/`);
  }
  vi.stubEnv("VERCEL", "1");
  expect((await visit("localhost:3000", "/admin/login")).status).toBe(307);
});
