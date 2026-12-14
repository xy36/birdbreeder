/** Settings for the whole site, read at build time. */

/** Where the web app lives, e.g. `https://app.example.org`. */
export const appUrl = import.meta.env.PUBLIC_APP_URL ?? '';

/** Store pages; empty until the listings are public. */
export const stores = {
  apple: import.meta.env.PUBLIC_APP_STORE_URL ?? '',
  google: import.meta.env.PUBLIC_PLAY_STORE_URL ?? '',
};

/** `production` only for the real domain; every other build stays unindexed. */
export const isProduction = import.meta.env.PUBLIC_SITE_ENV === 'production';
