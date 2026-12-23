import 'dart:convert';

import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:http/http.dart' as http;

/// Where the browser sends the user back to the Android app after signing in
/// with another service. AndroidManifest.xml and the server's list of
/// redirect addresses name it too.
const appSignInReturn = 'birdbreeder://login';

/// Where the web app opened at [address] continues after signing in with
/// another service: on its start page, or on the transfer the user came for.
Uri webSignInReturn(Uri address) {
  final code = transferCodeFromWebAddress(address);
  return Uri.parse(address.origin)
      .replace(path: code == null ? '/' : '/transfer/$code');
}

/// The ways to sign in that are switched on at the server at [url].
Future<Set<String>> fetchSignInProviders(
  String url,
  Map<String, String> headers, {
  http.Client? client,
}) async {
  final request = Uri.parse('$url/auth/v1/settings');
  final response = await (client?.get(request, headers: headers) ??
      http.get(request, headers: headers));
  if (response.statusCode != 200) {
    throw http.ClientException('settings ${response.statusCode}', request);
  }
  final settings = jsonDecode(response.body) as Map<String, dynamic>;
  final external = settings['external'] as Map<String, dynamic>? ?? const {};
  return {
    for (final MapEntry(:key, :value) in external.entries)
      if (value == true) key,
  };
}
