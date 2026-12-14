import {
  askServer,
  type Env,
  htmlHeaders,
  isCode,
  languageOf,
  problemPage,
  problemStatus,
  transferPage,
  type TransferPreview,
  visitorOf,
} from '../_lib/transfer';

/** `GET /t/<code>`: the transfer page with its link preview. */
export const onRequestGet: PagesFunction<Env, 'code'> = async (context) => {
  const { request, env, params } = context;
  const code = String(params.code);
  const lang = languageOf(request);
  const answer = isCode(code)
    ? await askServer<TransferPreview>(env, code, 'preview', visitorOf(request))
    : ({ kind: 'gone' } as const);
  if (answer.kind !== 'ok') {
    return new Response(problemPage(lang, answer.kind), {
      status: problemStatus[answer.kind],
      headers: htmlHeaders,
    });
  }
  const url = new URL(request.url);
  return new Response(
    transferPage({
      lang,
      code,
      pageUrl: `${url.origin}/t/${code}`,
      transfer: answer.value,
      env,
    }),
    { headers: htmlHeaders },
  );
};
