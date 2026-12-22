// Smoke test of the web app in a build without a server: it starts, saves in
// the browser's own database, finds the data again after a reload and offline,
// and lets only one tab use it.
import {
  button,
  expect,
  fillProfile,
  home,
  open,
  showSemantics,
  test,
  texts,
  watch,
} from './app.mjs';

async function createProfile(page) {
  await open(page);
  await fillProfile(page);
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
