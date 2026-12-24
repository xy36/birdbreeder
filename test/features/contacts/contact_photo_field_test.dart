import 'dart:typed_data';

import 'package:birdbreeder/features/contacts/widgets/contact_avatar.dart';
import 'package:birdbreeder/features/contacts/widgets/contact_photo_field.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/storage/blob_storage.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import '../../fixtures/memory_blob_storage.dart';

void main() {
  late BlobStorage storage;
  final photo = Uint8List.fromList(
    img.encodeJpg(img.Image(width: 40, height: 40)),
  );
  final karl = Contact.create().copyWith(firstName: 'Karl', lastName: 'Meier');

  setUpAll(() => LocaleSettings.setLocale(AppLocale.de));
  setUp(() {
    storage = ImageStore.storage;
    ImageStore.storage = MemoryBlobStorage();
  });
  tearDown(() => ImageStore.storage = storage);

  Future<void> show(
    WidgetTester tester,
    Future<Uint8List?> Function() pick,
  ) async {
    var contact = karl;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) => ContactPhotoField(
                contact: contact,
                pick: (_) => pick(),
                onChanged: (hash) => setState(
                  () => contact = contact.copyWith(photoHash: hash),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> choose(WidgetTester tester) async {
    await tester.tap(find.text(t.contacts.photo.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.bird.sections.photos.source_gallery));
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 25)),
      );
    }
  }

  testWidgets('a photo replaces the initials and can be removed', (
    tester,
  ) async {
    await show(tester, () async => photo);
    expect(find.text('KM'), findsOneWidget);

    await choose(tester);

    final hash = ImageStore.hashBytes(photo);
    expect(tester.widget<HashImage>(find.byType(HashImage)).hash, hash);
    expect(await ImageStore.hasThumbnail(hash), isTrue);
    expect(find.text(t.contacts.photo.change), findsOneWidget);

    await tester.tap(find.text(t.contacts.photo.remove));
    await tester.pump();
    expect(find.text('KM'), findsOneWidget);
    expect(find.byType(HashImage), findsNothing);
  });

  testWidgets('a cancelled or failed choice keeps the contact', (tester) async {
    await show(tester, () async => null);
    await choose(tester);
    expect(find.text('KM'), findsOneWidget);

    await show(tester, () async => throw Exception('no access'));
    await choose(tester);
    expect(find.text(t.contacts.photo.failed), findsOneWidget);
    expect(find.text('KM'), findsOneWidget);
  });

  test('initials come from the names, a dash stands for none', () {
    expect(ContactAvatar.initialsOf(karl), 'KM');
    expect(ContactAvatar.initialsOf(Contact.create()), '–');
    expect(ContactAvatar.initialsOf(null), '–');
  });
}
