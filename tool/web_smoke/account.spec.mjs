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

// Typing into the search of a list once replaced every character, which only
// a real browser shows.
test('creates a species while adding a bird', async ({ page }) => {
  const problems = watch(page);
  await open(page);
  await button(page, gate.register).click();
  await fill(page, online.email, `smoke-${randomUUID()}@example.com`);
  await fill(page, online.password, password);
  await fill(page, online.password_repeat, password);
  await button(page, online.submit_register).click();
  await fillProfile(page);

  await button(page, texts.home.actions.add_bird).click();
  await page.getByText(texts.species.select).click();
  const search = page.getByLabel(texts.common.search_hint, { exact: true });
  await expect(search).toBeFocused();
  await page.waitForTimeout(300);
  await page.keyboard.type('Rauchsittich', { delay: 20 });
  await expect(search).toHaveValue('Rauchsittich');
  await button(page, '„Rauchsittich“ anlegen').click();
  await expect(search).toBeHidden();
  await expect(page.getByRole('group', { name: /Rauchsittich/ }))
    .toBeVisible();
  expect(problems).toEqual([]);
});

// Google itself stays out of the test: a page in its place sends the browser
// back like the server does, with a code or with an error.
test('signs in with Google and comes back', async ({ page }) => {
  const problems = watch(page);
  const session = await newSession();
  const google = await offerGoogle(page, 'code=from-google', session);

  await open(page);
  await button(page, gate.sign_in).click();
  await button(page, online.continue_with_google).click();
  await page.waitForURL((url) => google.returned && url.pathname === '/');
  await showSemantics(page);
  await expect(button(page, texts.onboarding.save)).toBeVisible();

  expect(google.provider).toBe('google');
  const exchange = await page.evaluate(() => window.googleExchange);
  expect(exchange.auth_code).toBe('from-google');
  expect(exchange.code_verifier).toBeTruthy();
  // The code is spent and must not stay in the address.
  expect(page.url()).not.toContain('code=');
  expect(problems).toEqual([]);
});

test('stays signed out when Google is cancelled', async ({ page }) => {
  const problems = watch(page);
  const google = await offerGoogle(page,
    'error=access_denied&error_description=cancelled');

  await open(page);
  await button(page, gate.sign_in).click();
  await button(page, online.continue_with_google).click();
  await page.waitForURL((url) => google.returned && url.pathname === '/');
  await showSemantics(page);
  await expect(button(page, gate.sign_in)).toBeVisible();
  expect(problems).toEqual([]);
});

/**
 * Switches Google on, answers its page with `answer`, and hands out `session`
 * for the code.
 *
 * Changes the answers inside the page: the request for the settings still
 * goes to the server, so a browser that blocks it fails the test, and
 * intercepting requests to another origin differs between the browsers.
 */
async function offerGoogle(page, answer, session = null) {
  const seen = { returned: false };
  await page.addInitScript((session) => {
    const send = window.fetch;
    window.fetch = async (resource, options) => {
      const url = String(resource.url ?? resource);
      if (url.includes('/auth/v1/token?grant_type=pkce')) {
        window.googleExchange =
          await new Response(options.body).json();
        return Response.json(session);
      }
      const response = await send.call(window, resource, options);
      if (!url.endsWith('/auth/v1/settings')) return response;
      const settings = await response.json();
      settings.external.google = true;
      return Response.json(settings);
    };
  }, session);
  page.on('requestfailed', (request) => {
    console.log(`failed: ${request.url()} ${request.failure()?.errorText}`);
  });
  await page.route('**/auth/v1/authorize?**', (route) => {
    const query = new URL(route.request().url()).searchParams;
    seen.provider = query.get('provider');
    seen.returned = true;
    return route.fulfill({
      contentType: 'text/html',
      body: `<script>location.replace(${JSON.stringify(
        `${query.get('redirect_to')}?${answer}`)})</script>`,
    });
  });
  return seen;
}

/** The session of a new account, as the server hands it out. */
async function newSession() {
  const response = await fetch(`${process.env.SUPABASE_URL}/auth/v1/signup`, {
    method: 'POST',
    headers: {
      apikey: process.env.SUPABASE_PUBLISHABLE_KEY,
      'content-type': 'application/json',
    },
    body: JSON.stringify({
      email: `smoke-${randomUUID()}@example.com`,
      password,
    }),
  });
  const session = await response.json();
  expect(session.access_token).toBeTruthy();
  return session;
}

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
