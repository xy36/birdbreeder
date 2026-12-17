import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/backup/restore_and_restart.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:file_picker/file_picker.dart';

/// Lets the user pick a backup file and, once confirmed, restores it in the
/// browser, which then reloads.
///
/// A file that is no backup, or one from a newer app, is reported and
/// changes nothing.
Future<void> pickAndRestoreInBrowser(BuildContext context) async {
  final picked = await FilePicker.platform.pickFiles(withData: true);
  final file = picked?.files.firstOrNull;
  final bytes = file?.bytes;
  if (file == null || bytes == null || !context.mounted) return;
  try {
    BackupService.databaseOf(bytes);
  } on FormatException catch (e) {
    context.snackError(
      context.tr.backup.events.restore_failed(Error: restoreErrorMessage(e)),
    );
    return;
  }
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (_) => _ConfirmRestoreDialog(name: file.name),
  );
  if (confirmed != true) return;
  await restoreInBrowser(bytes);
}

class _ConfirmRestoreDialog extends StatelessWidget {
  const _ConfirmRestoreDialog({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.backup.restore_sheet;
    return AlertDialog(
      title: Text(tr.confirm_title),
      content: Text(tr.warning(Name: name)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(tr.back),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(tr.confirm_button),
        ),
      ],
    );
  }
}
