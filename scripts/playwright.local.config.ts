// Local-only override: same as the locked tests/acceptance config, but uses the system Chrome
// (CHROME_PATH) when Playwright's own browsers cannot be downloaded.
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { defineConfig } from '@playwright/test';
import base from '../tests/acceptance/playwright.config';

export default defineConfig({
  ...base,
  testDir: path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../tests/acceptance'),
  use: {
    ...base.use,
    baseURL: `http://localhost:${process.env.PORT}`,
    launchOptions: process.env.CHROME_PATH ? { executablePath: process.env.CHROME_PATH } : undefined,
  },
});
