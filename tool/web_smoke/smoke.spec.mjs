// Smoke test of the web app in a build without a server: it starts, saves in
// the browser's own database, finds the data again after a reload and offline,
// and lets only one tab use it.
import { fileURLToPath } from 'node:url';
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

test('restores a backup of the phone app from v1.13', async ({ page }) => {
  const problems = watch(page);
  await open(page);
  const pick = async (file) => {
    const chooser = page.waitForEvent('filechooser');
    await button(page, texts.onboarding.restore_backup).click();
    await (await chooser).setFiles(file);
  };

  await pick({
    name: 'notes.txt',
    mimeType: 'text/plain',
    buffer: Buffer.from('no backup'),
  });
  await expect(page.getByText(/Wiederherstellen fehlgeschlagen/).first())
    .toBeVisible();

  await pick(fileURLToPath(new URL(
    '../../test/fixtures/backups/v1_13.bbb.zip',
    import.meta.url,
  )));
  const loaded = page.waitForEvent('load');
  await button(page, texts.backup.restore_sheet.confirm_button).click();
  await loaded;
  await showSemantics(page);
  await expect(page.getByText(/, Alt\b/).first()).toBeVisible();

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

test('an update reaches two open tabs one after the other', async ({ page, context, server }) => {
  await createProfile(page);
  const second = await context.newPage();
  const problems = [...watch(page), ...watch(second)];
  await open(second);
  await expect(button(second, texts.web_tabs.use_here)).toBeVisible();

  // The running tab looks for a new version when it gets the focus back.
  server.deploy('999.0.0');
  await page.evaluate(() => {
    window.dispatchEvent(new Event('blur'));
    window.dispatchEvent(new Event('focus'));
  });
  const reload = button(page, texts.web_update.reload);
  await expect(reload).toBeVisible();
  await Promise.all([page.waitForEvent('load'), reload.click()]);
  await showSemantics(page);

  // The updated tab goes on with the data and has nothing left to offer; the
  // other one stays paused, so no old app touches the updated database.
  await expect(home(page)).toBeVisible();
  await expect(reload).toBeHidden();
  await expect(button(second, texts.web_tabs.use_here)).toBeVisible();
  await expect(home(second)).toBeHidden();
  expect(problems).toEqual([]);
});

test('the reset leaves nothing in the browser', async ({ page, context }) => {
  const problems = watch(page);
  await createProfile(page);
  // A shared Bestand has a database of its own, with data of others.
  await page.evaluate(() => new Promise((resolve, reject) => {
    localStorage.setItem('flutter.sync_linked_user:shared', '"user"');
    const request = indexedDB.open('birdbreeder-shared', 1);
    // The stores drift expects; the app opens the database for reminders.
    request.onupgradeneeded = () => {
      request.result.createObjectStore('files', { autoIncrement: true })
        .createIndex('fileName', 'name', { unique: true });
      request.result.createObjectStore('blocks');
    };
    request.onsuccess = () => resolve(request.result.close());
    request.onerror = () => reject(request.error);
  }));
  // The app reads its settings when it starts.
  await page.reload();
  await showSemantics(page);
  await expect(home(page)).toBeVisible();
  // Safari may keep the database's worker beyond a reload, and with it the
  // open database. Another page holding it open does the same reliably.
  const holder = await context.newPage();
  await holder.goto('/favicon.png');
  await holder.evaluate(async () => {
    const names = (await indexedDB.databases()).map(({ name }) => name);
    if (!names.includes('birdbreeder')) return;
    await new Promise((resolve, reject) => {
      const request = indexedDB.open('birdbreeder');
      request.onsuccess = () => resolve(window.held = request.result);
      request.onerror = () => reject(request.error);
    });
  });

  const { browser_data: reset } = texts.account;
  await button(page, /^Konto/).click();
  await button(page, new RegExp(`^${reset.title}`)).click();
  await expect(page.getByText(reset.confirm_title)).toBeVisible();
  await Promise.all([
    page.waitForEvent('load'),
    button(page, reset.confirm_action).last().click(),
  ]);

  await showSemantics(page);
  await expect(button(page, texts.onboarding.save)).toBeVisible();
  await expect(home(page)).toBeHidden();
  await expect.poll(() => page.evaluate(
    async () => (await indexedDB.databases()).map(({ name }) => name),
  )).not.toContain('birdbreeder-shared');

  // Nor does anything come back later.
  await page.reload();
  await showSemantics(page);
  await expect(button(page, texts.onboarding.save)).toBeVisible();
  expect(problems).toEqual([]);
});
