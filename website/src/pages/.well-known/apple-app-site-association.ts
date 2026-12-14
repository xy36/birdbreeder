import type { APIRoute } from 'astro';
import { appleAssociation } from '../../lib/well_known';

/** Built from `APPLE_TEAM_ID`; empty list of apps without it. */
export const GET: APIRoute = () =>
  new Response(
    JSON.stringify(
      appleAssociation(import.meta.env.APPLE_TEAM_ID) ?? {
        applinks: { details: [] },
      },
    ),
  );
