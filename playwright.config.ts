import { defineConfig, devices } from "@playwright/test";

const ciBrowser = process.env.CI ? { channel: "chrome" as const } : {};

export default defineConfig({
  testDir: "./e2e",
  fullyParallel: true,
  retries: process.env.CI ? 2 : 0,
  reporter: process.env.CI ? [["html", { open: "never" }], ["github"]] : "list",
  use: {
    baseURL: "http://127.0.0.1:3100",
    trace: "retain-on-failure",
    screenshot: "only-on-failure",
  },
  webServer: {
    command: "npm run dev -- --hostname 127.0.0.1 --port 3100",
    url: "http://127.0.0.1:3100/api/health",
    reuseExistingServer: !process.env.CI,
    timeout: 120_000,
    env: {
      ...process.env,
      CONTROL_ACCESS_KEY: "playwright-access-key",
      SESSION_SECRET: "playwright-session-secret-at-least-32-characters",
    },
  },
  projects: [
    { name: "desktop-chromium", use: { ...devices["Desktop Chrome"], ...ciBrowser } },
    { name: "mobile-chromium", use: { ...devices["Pixel 7"], ...ciBrowser } },
  ],
});
