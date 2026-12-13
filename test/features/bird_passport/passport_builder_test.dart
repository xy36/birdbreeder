import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/domain/bird_passport.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_builder.dart';
import 'package:birdbreeder/models/health/entity/health_record.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

import 'passport_fixtures.dart';

void main() {
  final now = DateTime.utc(2026, 12, 13);
  Future<List<int>?> original(String hash) async => [1, hash.length];
  Future<List<int>?> preview(String hash) async => [2];

  Future<BirdPassport> build({
    PassportOptions options = const PassportOptions(),
    PassportPrice? price,
  }) {
    final resources = sellerResources();
    return PassportBuilder(resources).build(
      bird: resources.birds.first,
      options: options,
      now: now,
      loadOriginal: original,
      loadThumbnail: preview,
      price: price,
    );
  }

  test('carries three generations of ancestors by default', () async {
    final passport = await build();

    expect(passport.ancestors.map((a) => a.originId), [
      'bf', 'bm', //
      'bff', 'bfm', 'bmf', 'bmm',
      'bfff', 'bffm', 'bfmf', 'bfmm', 'bmff', 'bmfm', 'bmmf', 'bmmm',
    ]);
    expect(passport.bird.fatherOriginId, 'bf');
    expect(passport.ancestors.first.motherOriginId, 'bfm');
  });

  test('ancestors carry basic data only by default', () async {
    final father = (await build()).ancestors.first;

    expect(father.ringNumber, 'R-bf');
    expect(father.speciesName, 'Kanarie');
    expect(father.colorName, 'Rot');
    expect(father.hatchYear, 2020);
    expect(father.breederName, 'Hans Alt');
    expect(father.hatchedAt, isNull);
    expect(father.images, isEmpty);
  });

  test('the bird carries lifecycle, health and photos but no notes', () async {
    final passport = await build();
    final bird = passport.bird;

    expect(bird.laidAt, DateTime.utc(2020, 3, 18));
    expect(bird.fledgedAt, DateTime.utc(2020, 5));
    expect(bird.notes, isNull);
    expect(bird.bredBySeller, isTrue);
    expect(bird.health.map((h) => h.kind), [
      HealthRecordKind.weight,
      HealthRecordKind.vaccination,
    ]);
    expect(bird.images, ['h1', 'h2']);
    expect(passport.images.keys, unorderedEquals(['h1', 'h2']));
    expect(passport.manifest.seller?.name, 'Erika Muster');
    expect(passport.manifest.seller?.breederNumber, 'Z-42');
  });

  test('options leave out what the seller switched off', () async {
    final passport = await build(
      options: const PassportOptions(
        lifecycle: false,
        health: false,
        images: false,
        notes: true,
        generations: 1,
      ),
    );

    expect(passport.ancestors.map((a) => a.originId), ['bf', 'bm']);
    expect(passport.bird.fledgedAt, isNull);
    expect(passport.bird.health, isEmpty);
    expect(passport.images, isEmpty);
    expect(passport.bird.notes, 'private');
  });

  test('full ancestor detail carries their photos too', () async {
    final passport = await build(
      options: const PassportOptions(ancestorDetail: AncestorDetail.full),
    );

    expect(passport.ancestors.first.images, ['h3']);
    expect(passport.ancestors.first.hatchedAt, DateTime.utc(2020, 4, 2));
  });

  test('a passed-on bird keeps the id where it was first recorded', () async {
    final resources = sellerResources();
    final bird = resources.birds.first.copyWith(originBirdId: 'first-home');

    final passport = await PassportBuilder(resources).build(
      bird: bird,
      options: const PassportOptions(generations: 0),
      now: now,
      loadOriginal: original,
      loadThumbnail: preview,
    );

    expect(passport.bird.originId, 'first-home');
  });

  group('codec', () {
    test('round-trips a passport', () async {
      final passport = await build(
        price: const PassportPrice(amount: 45, currency: 'EUR'),
      );
      const bytes = [1, 2, 3];
      final real = passport.copyWith(
        images: {sha256.convert(bytes).toString(): bytes},
        thumbnails: const {},
      );

      final decoded = PassportCodec.decode(PassportCodec.encode(real));

      expect(decoded.bird, real.bird);
      expect(decoded.ancestors, real.ancestors);
      expect(decoded.images, real.images);
      expect(decoded.manifest.price?.amount, 45);
      expect(decoded.manifest.options, real.manifest.options);
    });

    test('leaves out photos whose content does not match', () async {
      final passport = (await build()).copyWith(
        images: const {
          'not-the-hash': [9, 9],
        },
      );

      final decoded = PassportCodec.decode(PassportCodec.encode(passport));

      expect(decoded.images, isEmpty);
    });

    test('refuses a file that is not a passport', () {
      expect(
        () => PassportCodec.decode([1, 2, 3]),
        throwsA(
          isA<PassportFormatException>().having(
            (e) => e.problem,
            'problem',
            PassportProblem.notAPassport,
          ),
        ),
      );
    });

    test('refuses a passport of a newer format', () async {
      final passport = await build();
      final newer = passport.copyWith(
        manifest: passport.manifest.copyWith(format: 99),
      );

      expect(
        () => PassportCodec.decode(PassportCodec.encode(newer)),
        throwsA(
          isA<PassportFormatException>().having(
            (e) => e.problem,
            'problem',
            PassportProblem.newerFormat,
          ),
        ),
      );
    });
  });
}
