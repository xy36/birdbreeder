/**
 * Files that let the apps open links to `/t/*` and `/auth/*` directly
 * (universal links on iOS, app links on Android).
 */

/** Paths the apps handle. */
export const appPaths = ['/t/*', '/auth/*'];

/** The iOS bundle id and Android package of the release app. */
export const appId = 'com.xy36.birdbreeder';

/** `apple-app-site-association` for [teamId], or `null` without one. */
export function appleAssociation(teamId: string | undefined) {
  if (!teamId) return null;
  return {
    applinks: {
      details: [
        {
          appIDs: [`${teamId}.${appId}`],
          components: appPaths.map((path) => ({ '/': path })),
        },
      ],
    },
    webcredentials: { apps: [`${teamId}.${appId}`] },
  };
}

/** `assetlinks.json` for the signing certificates in [fingerprints]. */
export function androidAssetLinks(fingerprints: string | undefined) {
  const prints = (fingerprints ?? '')
    .split(',')
    .map((print) => print.trim().toUpperCase())
    .filter((print) => /^([0-9A-F]{2}:){31}[0-9A-F]{2}$/.test(print));
  return [
    {
      relation: ['delegate_permission/common.handle_all_urls'],
      target: {
        namespace: 'android_app',
        package_name: appId,
        sha256_cert_fingerprints: prints,
      },
    },
  ];
}
