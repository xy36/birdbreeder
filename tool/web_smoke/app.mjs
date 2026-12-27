// What the smoke tests share: the server, and how to operate a Flutter app.
import { readFileSync } from 'node:fs';
import { expect, test as base } from '@playwright/test';
import { serve } from './serve.mjs';

export { expect };

/** Every test gets its own server, so one can go down without the others. */
export const test = base.extend({
  server: async ({}, use) => {
    const server = await serve();
    await use(server);
    await server.stop();
  },
  baseURL: async ({ server }, use) => use(server.url),
  // The screenshot of a failure is not in the log, so describe every tab there.
  // Needs `context` to run before that closes.
  report: [async ({ browser, context: _ }, use, testInfo) => {
    await use();
    if (testInfo.status === testInfo.expectedStatus) return;
    for (const context of browser.contexts()) {
      for (const page of context.pages()) console.log(await describe(page));
    }
  }, { auto: true }],
});

/** What a tab shows, and whether it still draws; a hung one says neither. */
async function describe(page) {
  const state = page.evaluate(async () => {
    const drawn = await Promise.race([
      new Promise((done) => requestAnimationFrame(() => done(true))),
      new Promise((done) => setTimeout(() => done(false), 2000)),
    ]);
    const labels = [...document.querySelectorAll('flt-semantics')]
      .map((node) => node.getAttribute('aria-label')
        ?? (node.childElementCount ? '' : node.textContent))
      .filter(Boolean);
    return `visibility ${document.visibilityState}, drawing ${drawn}, `
      + `shows: ${labels.join(' | ').slice(0, 1500)}`;
  }).catch((error) => `no answer: ${error.message}`);
  const hung = new Promise((done) => setTimeout(done, 5000, 'tab hangs'));
  return `Tab ${page.url()}: ${await Promise.race([state, hung])}`;
}

export const texts = JSON.parse(
  readFileSync(new URL('../../lib/i18n/de.i18n.json', import.meta.url), 'utf8'),
);

/** Collects what must not happen while the app runs. */
export function watch(page) {
  const problems = [];
  page.on('pageerror', (error) => problems.push(`error: ${error.message}`));
  // A crashed tab otherwise only shows up as an element that never appears.
  page.on('crash', () => console.log(`Tab crashed: ${page.url()}`));
  page.on('console', (message) => {
    const text = message.text();
    if (/Content.Security.Policy|Refused to/i.test(text)) problems.push(text);
  });
  return problems;
}

/** Flutter draws on a canvas; its semantics tree appears on request. */
export async function showSemantics(page) {
  const placeholder = page.locator('flt-semantics-placeholder');
  await placeholder.waitFor({ state: 'attached' });
  await placeholder.evaluate((element) => element.click());
}

export async function open(page) {
  await page.goto('/');
  await showSemantics(page);
}

export async function fill(page, label, value) {
  const field = page.getByLabel(label, { exact: true });
  await field.click();
  await expect(field).toBeFocused();
  // Flutter attaches its text input shortly after the focus.
  await page.waitForTimeout(300);
  await page.keyboard.type(value, { delay: 20 });
  await expect(field).toHaveValue(value);
}

export const button = (page, name) => page.getByRole('button', { name });

/** The start page greets the saved profile, so it proves the data is there. */
export const home = (page) => page.getByText(/Rauch/).first();

export async function fillProfile(page) {
  await expect(button(page, texts.onboarding.save)).toBeVisible();
  await fill(page, texts.onboarding.first_name, 'Rauch');
  await fill(page, texts.onboarding.last_name, 'Test');
  await fill(page, texts.onboarding.breeder_number, 'A1');
  await button(page, texts.onboarding.save).click();
  await expect(home(page)).toBeVisible();
}
