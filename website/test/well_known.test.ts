import { describe, expect, it } from 'vitest';
import { androidAssetLinks, appleAssociation } from '../src/lib/well_known';

const print = Array.from({ length: 32 }, () => 'ab').join(':');

describe('deep link files', () => {
  it('associates the release app with transfer and sign-in links', () => {
    const file = appleAssociation('TEAM123456');
    expect(file?.applinks.details[0].appIDs).toEqual([
      'TEAM123456.com.xy36.birdbreeder',
    ]);
    expect(file?.applinks.details[0].components).toEqual([
      { '/': '/t/*' },
      { '/': '/auth/*' },
    ]);
  });

  it('needs a team id', () => {
    expect(appleAssociation(undefined)).toBeNull();
  });

  it('keeps only well-formed certificate fingerprints', () => {
    const [link] = androidAssetLinks(` ${print} , nonsense`);
    expect(link.target.package_name).toBe('com.xy36.birdbreeder');
    expect(link.target.sha256_cert_fingerprints).toEqual([print.toUpperCase()]);
  });
});
