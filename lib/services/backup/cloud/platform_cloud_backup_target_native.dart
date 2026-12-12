import 'package:birdbreeder/services/backup/cloud/cloud_backup_target.dart';
import 'package:birdbreeder/services/backup/cloud/icloud_backup_target.dart';
import 'package:birdbreeder/services/backup/cloud/saf_backup_target.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';

/// iCloud Drive on iOS, otherwise the Android folder at [safRootUri].
CloudBackupTarget platformCloudBackupTarget({String? safRootUri}) =>
    AppPlatform.isIOS
        ? const ICloudBackupTarget()
        : SafBackupTarget(rootUri: safRootUri);
