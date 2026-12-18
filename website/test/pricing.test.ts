import { readdirSync, readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { faq } from '../src/lib/faq';
import { euro, plans } from '../src/lib/pricing';

const migrations = new URL('../../supabase/migrations/', import.meta.url);

/** The latest limits per plan, as the server migrations set them. */
function serverLimits(): Map<string, [number | null, number | null]> {
  const limits = new Map<string, [number | null, number | null]>();
  const row = /\('(\w+)',\s*(null|\d+),\s*(null|\d+)\)/g;
  for (const file of readdirSync(migrations).sort()) {
    const sql = readFileSync(new URL(file, migrations), 'utf8');
    for (const block of sql.split(/insert into public\.plan_limits/i).slice(1)) {
      const values = block.split(';')[0];
      for (const [, plan, birds, images] of values.matchAll(row)) {
        const number = (v: string) => (v === 'null' ? null : Number(v));
        limits.set(plan, [number(birds), number(images)]);
      }
    }
  }
  return limits;
}

describe('pricing page', () => {
  it('promises exactly the limits the server syncs', () => {
    const server = serverLimits();
    for (const plan of plans.filter((p) => p.account)) {
      expect(server.get(plan.plan), plan.plan).toEqual([
        plan.activeBirds,
        plan.imagesPerBird,
      ]);
    }
  });

  it('formats prices for each language', () => {
    expect(euro(299, 'de')).toMatch(/^2,99\s€$/);
    expect(euro(2999, 'en')).toBe('€29.99');
  });
});

describe('faq', () => {
  it('asks the same number of questions in both languages', () => {
    expect(faq.en.items.length).toBe(faq.de.items.length);
  });
});
