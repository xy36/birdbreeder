import 'package:birdbreeder/services/backup/cloud/cloud_backup_target.dart';

/// The browser has no cloud-folder backend.
CloudBackupTarget platformCloudBackupTarget({String? safRootUri}) =>
    throw UnsupportedError('Cloud folder backups are not available on web.');
