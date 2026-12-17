import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/backup/browser_restore.dart';
import 'package:birdbreeder/features/backup/cubit/backup_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';

/// The backup card of the web app: download all data as a file and restore
/// one, and the photos on their own. The browser keeps no snapshots, so there
/// is no history to show.
class BrowserBackupCard extends StatelessWidget {
  const BrowserBackupCard({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.backup;
    return AccountCard(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
              ),
              icon: const Icon(AppIcons.download, size: 18),
              label: Text(tr.browser.download),
              onPressed: () => unawaited(
                context.read<BackupCubit>().downloadBrowserBackup(),
              ),
            ),
          ),
          AccountInfoStrip(text: tr.browser.download_hint),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
              ),
              icon: const Icon(AppIcons.restore, size: 18),
              label: Text(tr.actions.restore),
              onPressed: () => unawaited(pickAndRestoreInBrowser(context)),
            ),
          ),
          AccountInfoStrip(text: tr.restore_hint),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
              ),
              icon: const Icon(AppIcons.gallery, size: 18),
              label: Text(tr.browser.photos_download),
              onPressed: () =>
                  unawaited(context.read<BackupCubit>().downloadPhotos()),
            ),
          ),
          AccountInfoStrip(text: tr.browser.photos_download_hint),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
              ),
              icon: const Icon(AppIcons.imageOutlined, size: 18),
              label: Text(tr.browser.photos_import),
              onPressed: () =>
                  unawaited(context.read<BackupCubit>().importPhotos()),
            ),
          ),
          AccountInfoStrip(text: tr.browser.photos_import_hint),
        ],
      ),
    );
  }
}
