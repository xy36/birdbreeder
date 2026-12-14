import type { APIRoute } from 'astro';
import { androidAssetLinks } from '../../lib/well_known';

/** Built from `ANDROID_CERT_SHA256` (comma-separated fingerprints). */
export const GET: APIRoute = () =>
  new Response(
    JSON.stringify(androidAssetLinks(import.meta.env.ANDROID_CERT_SHA256)),
  );
