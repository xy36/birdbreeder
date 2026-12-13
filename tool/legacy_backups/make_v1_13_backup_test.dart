// Writes test/fixtures/backups/v1_13.bbb.zip with the code of v1.13.0.
//
// Runs only inside a checkout of the tag v1.13.0, never in this repository:
// see README.md next to this file.
// ignore_for_file: depend_on_referenced_packages
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_image/entity/bird_image.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair_status.dart';
import 'package:birdbreeder/models/breeding/entity/brood.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/models/finance/entity/finance.dart';
import 'package:birdbreeder/models/finance/entity/finance_category.dart';
import 'package:birdbreeder/models/finance/finance_category_kind.dart';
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

Uint8List _png(int seed) {
  final image = Image(width: 8, height: 8);
  for (final pixel in image) {
    pixel.setRgb(seed * 40 % 256, pixel.x * 30, pixel.y * 30);
  }
  return encodePng(image);
}

void main() {
  test('write the v1.13 backup', () async {
    final out = Platform.environment['BACKUP_OUT']!;
    final docs = await Directory.systemTemp.createTemp('v113');
    PathProviderPlatform.instance = _Documents(docs.path);
    SharedPreferences.setMockInitialValues({});
    s1.registerSingleton(LoggingService());
    registerLocal();

    await _create(
      Contact.create().copyWith(
        id: 'own',
        firstName: 'Alt',
        lastName: 'Züchter',
        number: 'DE-V113',
        city: 'Altstadt',
        isAppUser: true,
      ),
    );
    await _create(
      Contact.create().copyWith(id: 'buyer', firstName: 'Käufer', lastName: 'A'),
    );
    await _create(
      Species(
        id: 'canary',
        name: 'Kanarienvogel',
        latName: 'Serinus canaria',
        incubationDays: 13,
        fledgeDays: 21,
      ),
    );
    await _create(BirdColor(id: 'yellow', name: 'Gelb', hex: '#F2C94C'));
    await _create(
      Cage(
        id: 'aviary',
        name: 'Voliere 1',
        description: null,
        width: 200,
        height: 180,
        depth: 100,
        type: CageType.aviary,
      ),
    );
    final hatched = DateTime(2024, 4, 2);
    Bird bird(String id, Sex sex, {String? father, String? mother}) => Bird(
          id: id,
          ringNumber: 'DE-V113-$id',
          speciesId: 'canary',
          colorId: 'yellow',
          ownerId: 'own',
          breederId: 'own',
          sex: sex,
          fatherId: father,
          motherId: mother,
          cageId: 'aviary',
          hatchedAt: hatched,
          notes: 'Notiz $id',
        );
    await _create(bird('father', Sex.male));
    await _create(bird('mother', Sex.female));
    await _create(
      bird('young', Sex.female, father: 'father', mother: 'mother').copyWith(
        saleStatus: SaleStatus.sold,
        soldAt: DateTime(2025, 1, 10),
        finalPrice: 45,
        soldToId: 'buyer',
      ),
    );
    await _create(
      bird('dead', Sex.male).copyWith(diedAt: DateTime(2025, 3, 1)),
    );
    await _create(
      BreedingPair(
        id: 'pair',
        start: DateTime(2024, 3, 1),
        end: null,
        fatherId: 'father',
        motherId: 'mother',
        cageId: 'aviary',
        status: BreedingPairStatus.active,
        notes: null,
      ),
    );
    await _create(
      Brood(
        id: 'brood',
        start: DateTime(2024, 3, 15),
        end: null,
        notes: null,
        cage: 'aviary',
        breedingPair: 'pair',
      ),
    );
    await _create(
      Egg(
        id: 'egg',
        broodId: 'brood',
        number: 1,
        laidAt: DateTime(2024, 3, 18),
        hatchedAt: hatched,
        status: EggStatus.hatched,
        birdId: 'young',
      ),
    );
    await _create(
      const FinanceCategory(
        id: 'sales',
        name: 'Verkauf',
        color: '#2E7D32',
        kind: FinanceCategoryKind.income,
      ),
    );
    await _create(
      Finance(
        id: 'sale',
        categoryId: 'sales',
        amount: 45,
        title: 'Verkauf DE-V113-young',
        birdId: 'young',
        date: DateTime(2025, 1, 10),
      ),
    );
    final hash = await ImageStore.put(_png(1));
    await _create(BirdImage(id: 'photo', birdId: 'young', hash: hash));

    final bundle = await BackupService.createExportBundle();
    await bundle.copy(out);
    expect(ZipDecoder().decodeBytes(File(out).readAsBytesSync()), isNotEmpty);
  });
}
