import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/services/backup/cloud/saf_backup_target.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() => LocaleSettings.setLocale(AppLocale.de));

  group('SafBackupTarget.displayName', () {
    test('shows the device path of a picked local folder once', () {
      expect(
        SafBackupTarget.displayName(
          'content://com.android.externalstorage.documents/tree/'
              'primary%3ADocuments%2FBBCloud/document/primary%3ADocuments%2FBBCloud',
          'BBCloud',
        ),
        'Gerät/Documents/BBCloud',
      );
    });

    test('handles a bare tree uri', () {
      expect(
        SafBackupTarget.displayName(
          'content://com.android.externalstorage.documents/tree/'
              'primary%3ABackups',
          'Backups',
        ),
        'Gerät/Backups',
      );
    });

    test('names a known cloud provider with the folder', () {
      expect(
        SafBackupTarget.displayName(
          'content://com.google.android.apps.docs.storage/tree/abc123',
          'BirdBreeder',
        ),
        'Google Drive / BirdBreeder',
      );
    });
  });
}
