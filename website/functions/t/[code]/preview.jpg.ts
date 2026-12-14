import {
  askServer,
  type Env,
  isCode,
  type TransferPreview,
  visitorOf,
} from '../../_lib/transfer';

/**
 * `GET /t/<code>/preview.jpg`: the preview photo under a stable address.
 *
 * The signed link from the server lasts minutes; messengers may fetch the
 * image later, so each request asks for a fresh link and passes the bytes on.
 */
export const onRequestGet: PagesFunction<Env, 'code'> = async (context) => {
  const { request, env, params } = context;
  const code = String(params.code);
  if (!isCode(code)) return new Response(null, { status: 404 });
  const answer = await askServer<TransferPreview>(
    env,
    code,
    'preview',
    visitorOf(request),
  );
  const link = answer.kind === 'ok' ? answer.value.preview_url : null;
  if (!link) return new Response(null, { status: 404 });
  const image = await fetch(link);
  if (!image.ok) return new Response(null, { status: 404 });
  return new Response(image.body, {
    headers: {
      'Content-Type': image.headers.get('content-type') ?? 'image/jpeg',
      'Cache-Control': 'public, max-age=300',
      'X-Robots-Tag': 'noindex',
    },
  });
};
