// @ts-check
import { defineConfig } from 'astro/config';

/**
 * Static site for <domain>. The only server-side part is the transfer page
 * `/t/<code>`, a Cloudflare Pages Function in `functions/` (B-43).
 */
export default defineConfig({
  // Unset repository variables arrive as empty strings.
  site: process.env.PUBLIC_SITE_URL || 'http://localhost:4321',
  output: 'static',
  trailingSlash: 'ignore',
  build: { format: 'directory' },
});
