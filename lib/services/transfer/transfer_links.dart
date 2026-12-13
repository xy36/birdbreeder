/// Base URL of the website that serves `/t/<code>`, set at build time with
/// `--dart-define=BIRDBREEDER_WEB_URL=https://…`. Empty until the website
/// exists (package 3.6); then only the code is shared.
const webBaseUrl = String.fromEnvironment('BIRDBREEDER_WEB_URL');

/// [code] as the user reads it, e.g. `ABCDE-FGHJK`.
String formatTransferCode(String code) =>
    code.length == 10 ? '${code.substring(0, 5)}-${code.substring(5)}' : code;

/// The link to the transfer page, or null while no website is configured.
String? transferLink(String code) {
  if (webBaseUrl.isEmpty) return null;
  final base = webBaseUrl.endsWith('/')
      ? webBaseUrl.substring(0, webBaseUrl.length - 1)
      : webBaseUrl;
  return '$base/t/$code';
}
