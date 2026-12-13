// Writes test/fixtures/backups/v1_18.bbb.zip with the code of v1.18.0.
//
// Runs only inside a checkout of the tag v1.18.0, never in this repository:
// see README.md next to this file.
// ignore_for_file: depend_on_referenced_packages
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/features/account/demo/demo_data.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:birdbreeder/models/ressources/entity/bird_color.dart';
import 'package:birdbreeder/models/ressources/entity/cage.dart';
import 'package:birdbreeder/models/ressources/entity/species.dart';
import 'package:birdbreeder/services/backup/backup_service.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/services/local_injection.dart';
import 'package:birdbreeder/services/logging_service.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Documents extends PathProviderPlatform with MockPlatformInterfaceMixin {
  _Documents(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;

  @override
  Future<String?> getTemporaryPath() async => root;

  @override
  Future<String?> getApplicationSupportPath() async => root;
}

Future<void> _create<T>(T model) async {
  final result = await s1<ICrudRepository<T>>().create(model);
  if (result.isError) {
    throw StateError('could not store $model: ${result.asError!.error}');
  }
}

Future<void> _createAll<T>(List<T> models) async {
  for (final model in models) {
    await _create(model);
  }
}

Uint8List _png(int seed) {
  final image = Image(width: 8, height: 8);
  for (final pixel in image) {
    pixel.setRgb(seed * 40 % 256, pixel.x * 30, pixel.y * 30);
  }
  return encodePng(image);
}

void main() {
  test('write the v1.18 backup', () async {
    final out = Platform.environment['BACKUP_OUT']!;
    final docs = await Directory.systemTemp.createTemp('v118');
    PathProviderPlatform.instance = _Documents(docs.path);
    SharedPreferences.setMockInitialValues({});
    s1.registerSingleton(LoggingService());
    registerLocal();

    await _create(
      Contact.create().copyWith(
        id: 'own',
        firstName: 'Neu',
        lastName: 'Züchter',
        number: 'DE-V118',
        city: 'Neustadt',
        isAppUser: true,
      ),
    );
    final data = DemoData.build(
      now: DateTime(2026, 6, 1),
      ownerId: 'own',
      idPrefix: 'v118',
    );
    await _createAll<Contact>(data.contacts);
    await _createAll<Species>(data.species);
    await _createAll<BirdColor>(data.colors);
    await _createAll<Cage>(data.cages);
    await _createAll<FinanceCategory>(data.financeCategories);
    await _createAll<Bird>(data.birds);
    await _createAll<BreedingPair>(data.pairs);
    await _createAll<Brood>(data.broods);
    await _createAll<Egg>(data.eggs);
    await _createAll<Finance>(data.finances);
    await _createAll<HealthRecord>(data.healthRecords);
    for (final (i, bird) in data.birds.take(3).indexed) {
      final hash = await ImageStore.put(_png(i + 1));
      await _create(BirdImage(id: 'photo$i', birdId: bird.id, hash: hash));
    }

    final bundle = await BackupService.createExportBundle();
    await bundle.copy(out);
    expect(ZipDecoder().decodeBytes(File(out).readAsBytesSync()), isNotEmpty);
  });
}
