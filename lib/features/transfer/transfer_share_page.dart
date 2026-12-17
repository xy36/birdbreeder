import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/transfer/transfer_texts.dart';
import 'package:birdbreeder/services/server/contracts/server_transfer.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

/// Shows the code, QR code and link of a new or open transfer (package 3.5).
@RoutePage()
class TransferSharePage extends StatelessWidget {
  /// Creates the page for [transfer].
  const TransferSharePage({required this.transfer, super.key});

  /// The transfer to share.
  final ServerTransfer transfer;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.transfer.share;
    final theme = Theme.of(context);
    final code = formatTransferCode(transfer.code);
    final link = transferLink(transfer.code);
    return Scaffold(
      appBar: AppBar(title: Text(tr.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                transferTitle(
                  transfer.preview,
                  context.tr.transfer.list.unknown_bird,
                ),
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Semantics(
                      label: '${tr.code_label} $code',
                      child: QrImageView(
                        data: link ?? transfer.code,
                        size: 220,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                tr.code_label,
                style: theme.textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              SelectableText(
                code,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                tr.valid_until(
                  Date: context.formatDate(transfer.expiresAt.toLocal()),
                ),
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              if (link != null) ...[
                const SizedBox(height: 8),
                SelectableText(link, textAlign: TextAlign.center),
              ],
              const SizedBox(height: 16),
              Text(tr.instructions, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(AppIcons.copyCode),
                      label: Text(tr.copy),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: code));
                        if (context.mounted) context.snackInfo(tr.copied);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      icon: const Icon(AppIcons.share),
                      label: Text(tr.share),
                      onPressed: () => _share(
                        context,
                        link == null
                            ? tr.share_text(Code: code)
                            : tr.share_text_link(Link: link, Code: code),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.router.maybePop(),
                child: Text(tr.done),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shares [text], or copies it where the browser has no share sheet.
///
/// Most desktop browsers lack one; there the text goes to the clipboard,
/// ready to paste into a message, instead of a mail program opening.
Future<void> _share(BuildContext context, String text) async {
  final tr = context.tr.transfer.share;
  try {
    await SharePlus.instance.share(
      ShareParams(text: text, mailToFallbackEnabled: false),
    );
  } on Exception {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) context.snackInfo(tr.copied);
  }
}
