// Smoke test of the web app in a build without a server: it starts, saves in
// the browser's own database, finds the data again after a reload and offline,
// and lets only one tab use it.
import { readFileSync } from 'node:fs';
import { expect, test as base } from '@playwright/test';
import { serve } from './serve.mjs';

/** Every test gets its own server, so one can go down without the others. */
const test = base.extend({
  server: async ({}, use) => {
    const server = await serve();
    await use(server);
    await server.stop();
  },
  baseURL: async ({ server }, use) => use(server.url),
});

const texts = JSON.parse(
  readFileSync(new URL('../../lib/i18n/de.i18n.json', import.meta.url), 'utf8'),
);

/** Collects what must not happen while the app runs. */
function watch(page) {
  const problems = [];
  page.on('pageerror', (error) => problems.push(`error: ${error.message}`));
  page.on('console', (message) => {
    const text = message.text();
    if (/Content.Security.Policy|Refused to/i.test(text)) problems.push(text);
  });
  return problems;
}

/** Flutter draws on a canvas; its semantics tree appears on request. */
async function showSemantics(page) {
  const placeholder = page.locator('flt-semantics-placeholder');
  await placeholder.waitFor({ state: 'attached' });
  await placeholder.evaluate((element) => element.click());
}

async function open(page) {
  await page.goto('/');
  await showSemantics(page);
}

async function fill(page, label, value) {
  const field = page.getByLabel(label, { exact: true });
  await field.click();
  await expect(field).toBeFocused();
  // Flutter attaches its text input shortly after the focus.
  await page.waitForTimeout(300);
  await page.keyboard.type(value, { delay: 20 });
  await expect(field).toHaveValue(value);
}

const button = (page, name) => page.getByRole('button', { name });

/** The start page greets the saved profile, so it proves the data is there. */
const home = (page) => page.getByText(/Rauch/).first();

async function createProfile(page) {
  await open(page);
  await expect(button(page, texts.onboarding.save)).toBeVisible();
  await fill(page, texts.onboarding.first_name, 'Rauch');
  await fill(page, texts.onboarding.last_name, 'Test');
  await fill(page, texts.onboarding.breeder_number, 'A1');
  await button(page, texts.onboarding.save).click();
  await expect(home(page)).toBeVisible();
}

test('keeps the data over a reload and without the server', async ({ page, server }) => {
  const problems = watch(page);
  await createProfile(page);

  await page.reload();
  await showSemantics(page);
  await expect(home(page)).toBeVisible();

  await page.evaluate(() => navigator.serviceWorker.ready);
  await server.stop();
  await page.reload();
  await showSemantics(page);
  await expect(home(page)).toBeVisible();

  expect(problems).toEqual([]);
});

test('only one tab uses the data', async ({ page, context }) => {
  await createProfile(page);

  const second = await context.newPage();
  const problems = watch(second);
  await open(second);
  const takeOver = button(second, texts.web_tabs.use_here);
  await expect(takeOver).toBeVisible();

  // Both tabs start afresh: one with the app, the other paused.
  await Promise.all([
    second.waitForEvent('load'),
    page.waitForEvent('load'),
    takeOver.click(),
  ]);
  await showSemantics(second);
  await showSemantics(page);
  await expect(home(second)).toBeVisible();
  await expect(button(page, texts.web_tabs.use_here)).toBeVisible();
  expect(problems).toEqual([]);
});
