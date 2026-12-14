/**
 * The operator's details for the imprint (§ 5 DDG).
 *
 * They are only known once the business is registered (owner to-do). A
 * production build refuses to run with them missing, so the real domain never
 * goes live with an empty imprint.
 */
export interface Operator {
  name: string;
  street: string;
  city: string;
  email: string;
  vatId?: string;
}

function read(): Operator | null {
  const env = import.meta.env;
  const name = env.PUBLIC_OPERATOR_NAME;
  const street = env.PUBLIC_OPERATOR_STREET;
  const city = env.PUBLIC_OPERATOR_CITY;
  const email = env.PUBLIC_OPERATOR_EMAIL;
  if (!name || !street || !city || !email) return null;
  return { name, street, city, email, vatId: env.PUBLIC_OPERATOR_VAT_ID };
}

/** The operator, or `null` in test builds without the details. */
export const operator: Operator | null = read();

if (import.meta.env.PUBLIC_SITE_ENV === 'production' && operator === null) {
  throw new Error(
    'Production build needs PUBLIC_OPERATOR_NAME, _STREET, _CITY and _EMAIL.',
  );
}
