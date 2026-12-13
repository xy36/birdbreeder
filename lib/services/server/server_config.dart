/// Where the optional Birdbreeder server lives, set at build time.
///
/// Builds without `--dart-define=SUPABASE_URL=…` and
/// `--dart-define=SUPABASE_PUBLISHABLE_KEY=…` have no server: the app stays
/// local-only and hides every account feature (B-13).
class ServerConfig {
  /// Creates a configuration for [url] and its public [publishableKey].
  const ServerConfig({required this.url, required this.publishableKey});

  /// Reads the configuration from the build's `--dart-define` values.
  factory ServerConfig.fromEnvironment() => const ServerConfig(
        url: String.fromEnvironment('SUPABASE_URL'),
        publishableKey: String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY'),
      );

  /// Base URL of the Supabase project, e.g. `http://127.0.0.1:54321`.
  final String url;

  /// The project's public key (publishable or legacy anon key); never the
  /// secret or service-role key.
  final String publishableKey;

  /// Whether this build talks to a server at all.
  bool get isConfigured => url.isNotEmpty && publishableKey.isNotEmpty;
}
