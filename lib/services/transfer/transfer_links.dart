/// Base URL of the website that serves `/t/<code>`, set at build time with
/// `--dart-define=BIRDBREEDER_WEB_URL=https://…`. Empty until the website
/// exists (package 3.6); then only the code is shared.
const webBaseUrl = String.fromEnvironment('BIRDBREEDER_WEB_URL');

/// The app's own link scheme, `birdbreeder://t/<code>` (package 3.7).
const transferScheme = 'birdbreeder';

/// Characters a transfer code may contain; the server never issues others.
final _codePattern = RegExp(r'^[A-HJKMNP-TV-Z2-9]{10}$');

/// [input] without spaces and dashes, upper case.
String normalizeTransferCode(String input) =>
    input.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');

/// Whether [input] is a transfer code once normalised.
bool isTransferCode(String input) =>
    _codePattern.hasMatch(normalizeTransferCode(input));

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

/// The transfer code in a scanned or opened [input], or null.
///
/// Accepts a bare code, `birdbreeder://t/<code>` and the website link
/// `https://<website>/t/<code>`. Links to any other host are ignored, so a
/// foreign QR code cannot pass itself off as a transfer. [website] defaults
/// to [webBaseUrl].
String? transferCodeFrom(String input, {String website = webBaseUrl}) {
  final text = input.trim();
  if (!text.contains('://')) {
    return isTransferCode(text) ? normalizeTransferCode(text) : null;
  }
  final uri = Uri.tryParse(text);
  if (uri == null) return null;
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  final candidate = switch (uri.scheme) {
    transferScheme when uri.host == 't' && segments.length == 1 => segments[0],
    'https'
        when _isWebsite(uri, website) &&
            segments.length == 2 &&
            segments[0] == 't' =>
      segments[1],
    _ => null,
  };
  return candidate != null && isTransferCode(candidate)
      ? normalizeTransferCode(candidate)
      : null;
}

/// The code in the web app's own address `/transfer/<code>`, the target of
/// "Accept in the browser" on the transfer page.
String? transferCodeFromWebAddress(Uri address) {
  final segments = address.pathSegments.where((s) => s.isNotEmpty).toList();
  if (segments.length != 2 || segments[0] != 'transfer') return null;
  return isTransferCode(segments[1])
      ? normalizeTransferCode(segments[1])
      : null;
}

bool _isWebsite(Uri uri, String website) {
  final host = Uri.tryParse(website)?.host ?? '';
  return host.isNotEmpty && uri.host.toLowerCase() == host.toLowerCase();
}
