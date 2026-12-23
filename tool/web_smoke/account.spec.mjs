// Smoke test of the web app with an account, against a local Supabase: the
// data reaches a second device and comes back changed, and signing out
// removes it from this one.
//
// Needs a web build for that server and its address in SUPABASE_URL.
import { randomUUID } from 'node:crypto';
import {
  button,
  expect,
  fill,
  fillProfile,
  home,
  open,
  showSemantics,
  test,
  texts,
  watch,
} from './app.mjs';

const { gate, account: { online } } = texts;
const password = 'Rauchtest-Passwort';

test('syncs to a second device and leaves nothing after signing out',
  async ({ page, browser, baseURL }) => {
    const email = `smoke-${randomUUID()}@example.com`;
    const problems = watch(page);

    await open(page);
    await button(page, gate.register).click();
    await fill(page, online.email, email);
    await fill(page, online.password, password);
    await fill(page, online.password_repeat, password);
    await button(page, online.submit_register).click();
    const uploaded = page.waitForResponse(
      (response) => response.url().includes('/rpc/sync_push')
        && response.request().postData().includes('Rauch')
        && response.ok(),
    );
    await fillProfile(page);
    await uploaded;

    // The second device shows the profile without asking for one.
    const device = await browser.newContext({ baseURL });
    const other = await device.newPage();
    const otherProblems = watch(other);
    await signIn(other, email);
    await expect(home(other)).toBeVisible();

    // And back: a bird added there reaches this one.
    await addBird(other, 'DE-RAUCH-1');
    expect(otherProblems).toEqual([]);
    await device.close();
    await page.reload();
    await showSemantics(page);
    await button(page, /^Vögel\s+Tab/).click();
    await expect(page.getByText(/DE-RAUCH-1/).first()).toBeVisible();

    await button(page, /^Konto/).click();
    await button(page, online.sign_out).click();
    // The dialog repeats the label; its button comes last.
    await expect(page.getByText(online.sign_out_title)).toBeVisible();
    await Promise.all([
      page.waitForEvent('load'),
      button(page, online.sign_out).last().click(),
    ]);
    await showSemantics(page);
    await expect(button(page, gate.sign_in)).toBeVisible();
    await expect(home(page)).toBeHidden();

    expect(problems).toEqual([]);
  });

async function signIn(page, email) {
  await open(page);
  await button(page, gate.sign_in).click();
  await fill(page, online.email, email);
  await fill(page, online.password, password);
  await button(page, online.submit_sign_in).last().click();
}

/** Adds a bird from the start page and waits until the server has it. */
async function addBird(page, ringNumber) {
  const uploaded = page.waitForResponse(
    (response) => response.url().includes('/rpc/sync_push')
      && response.request().postData().includes(ringNumber)
      && response.ok(),
  );
  await button(page, texts.home.actions.add_bird).click();
  // This field's name is its placeholder, gone once it holds text.
  await page.getByLabel(texts.common.ringnumber, { exact: true }).click();
  await page.waitForTimeout(300);
  await page.keyboard.type(ringNumber, { delay: 20 });
  await expect(page.getByRole('textbox').first()).toHaveValue(ringNumber);
  await button(page, texts.home.actions.add_bird).last().click();
  await uploaded;
}
