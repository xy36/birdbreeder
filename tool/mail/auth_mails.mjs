// The mails Supabase Auth sends, in the language of the account.
//
//   node tool/mail/auth_mails.mjs render <folder>   writes them as files
//   node tool/mail/auth_mails.mjs deploy <ref>      sets them on a project
//
// Supabase keeps one template per mail, so each holds all languages and picks
// one by the `locale` the app stores when registering; German is the
// fallback. The texts are in supabase/templates/auth_mails.json. `deploy`
// needs SUPABASE_ACCESS_TOKEN.
import { mkdir, readFile, writeFile } from 'node:fs/promises';
import { join } from 'node:path';

const source = new URL('../../supabase/templates/auth_mails.json',
  import.meta.url);
const fallback = 'de';

/** A Go template that prints [pick] of the text in the account's language. */
function localized(texts, pick) {
  const others = Object.keys(texts).filter((code) => code !== fallback);
  const branches = others.map((code, index) =>
    `{{ ${index === 0 ? 'if' : 'else if'} eq (printf "%v" .Data.locale) ` +
    `"${code}" }}${pick(texts[code])}`);
  return `${branches.join('')}{{ else }}${pick(texts[fallback])}{{ end }}`;
}

const code = '<p style="font-size:32px;font-weight:bold;letter-spacing:6px;' +
  'text-align:center;margin:24px 0">{{ .Token }}</p>';
const button = (label) => '<p style="text-align:center;margin:24px 0">' +
  '<a href="{{ .ConfirmationURL }}" style="background:#3d6b4f;color:#ffffff;' +
  'text-decoration:none;padding:12px 24px;border-radius:24px;' +
  `display:inline-block">${label}</a></p>`;

const body = (text) => `<h1 style="font-size:20px">${text.subject}</h1>` +
  `<p>${text.text}</p>${text.button ? button(text.button) : code}` +
  `<p style="font-size:13px;color:#5f6b63">${text.ignore}</p>`;

const page = (content) => '<div style="font-family:Arial,sans-serif;' +
  'font-size:16px;line-height:1.5;color:#1d2a22;max-width:480px;' +
  'margin:0 auto;padding:24px">' +
  '<p style="font-weight:bold;color:#3d6b4f">Birdbreeder</p>' +
  `${content}</div>\n`;

const mails = Object.fromEntries(
  Object.entries(JSON.parse(await readFile(source, 'utf8'))).map(
    ([name, texts]) => [name, {
      subject: localized(texts, (text) => text.subject),
      content: page(localized(texts, body)),
    }]));

async function render(folder) {
  await mkdir(folder, { recursive: true });
  for (const [name, mail] of Object.entries(mails)) {
    await writeFile(join(folder, `${name}.html`), mail.content);
    await writeFile(join(folder, `${name}.subject.txt`), mail.subject);
  }
}

async function deploy(ref) {
  const token = process.env.SUPABASE_ACCESS_TOKEN;
  if (!token) throw new Error('set SUPABASE_ACCESS_TOKEN');
  const settings = {};
  for (const [name, mail] of Object.entries(mails)) {
    settings[`mailer_subjects_${name}`] = mail.subject;
    settings[`mailer_templates_${name}_content`] = mail.content;
  }
  const response = await fetch(
    `https://api.supabase.com/v1/projects/${ref}/config/auth`, {
      method: 'PATCH',
      headers: {
        Authorization: `Bearer ${token}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify(settings),
    });
  if (!response.ok) {
    throw new Error(`${response.status} ${(await response.text())
      .slice(0, 300)}`);
  }
  console.log(`Mails set: ${Object.keys(mails).join(', ')}.`);
}

const [mode, target] = process.argv.slice(2);
const action = { render, deploy }[mode];
if (!action || !target) {
  console.error('usage: node auth_mails.mjs render <folder> | deploy <ref>');
  process.exit(2);
}
await action(target);
