import {
  askServer,
  type Env,
  htmlHeaders,
  isCode,
  languageOf,
  problemPage,
  problemStatus,
  visitorOf,
} from '../../_lib/transfer';

/**
 * `POST /t/<code>/download`: hands out the package and uses the code up.
 *
 * A form post, never a plain link, so link previews and crawlers cannot take
 * the bird away from the buyer by fetching the page.
 */
export const onRequestPost: PagesFunction<Env, 'code'> = async (context) => {
  const { request, env, params } = context;
  const code = String(params.code);
  const answer = isCode(code)
    ? await askServer<{ package_url: string }>(
        env,
        code,
        'download',
        visitorOf(request),
      )
    : ({ kind: 'gone' } as const);
  if (answer.kind !== 'ok') {
    return new Response(problemPage(languageOf(request), answer.kind), {
      status: problemStatus[answer.kind],
      headers: htmlHeaders,
    });
  }
  return Response.redirect(answer.value.package_url, 303);
};
