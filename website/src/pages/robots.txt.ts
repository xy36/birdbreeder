import type { APIRoute } from 'astro';
import { isProduction } from '../lib/site';

/** Test deployments stay out of search engines. */
export const GET: APIRoute = () =>
  new Response(
    isProduction
      ? 'User-agent: *\nDisallow: /t/\n'
      : 'User-agent: *\nDisallow: /\n',
  );
