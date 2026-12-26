import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:url_launcher/url_launcher.dart';

/// Links to the imprint and the privacy policy on the website.
///
/// Shows nothing while no website is configured at build time.
class LegalLinks extends StatelessWidget {
  /// Creates the links; tests pass their own [website] and [onOpen].
  const LegalLinks({
    super.key,
    this.website = webBaseUrl,
    this.onOpen = _open,
  });

  /// Address of the website.
  final String website;

  /// Opens a page.
  final void Function(Uri page) onOpen;

  static void _open(Uri page) =>
      unawaited(launchUrl(page, mode: LaunchMode.externalApplication));

  @override
  Widget build(BuildContext context) {
    if (website.isEmpty) return const SizedBox.shrink();
    final tr = context.tr.common.legal;
    final site = Uri.parse(website);
    final style = TextButton.styleFrom(
      textStyle: Theme.of(context).textTheme.bodySmall,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [
          TextButton(
            style: style,
            onPressed: () => onOpen(site.resolve('/impressum/')),
            child: Text(tr.imprint),
          ),
          TextButton(
            style: style,
            onPressed: () => onOpen(site.resolve('/datenschutz/')),
            child: Text(tr.privacy),
          ),
        ],
      ),
    );
  }
}
