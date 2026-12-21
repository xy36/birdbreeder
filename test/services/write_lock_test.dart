import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/database/app_database.dart'
    show AppDatabase;
import 'package:birdbreeder/services/trash/trash_service.dart';
import 'package:birdbreeder/services/write_lock.dart';
import 'package:birdbreeder/shared/repositories/i_crud_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/test_repositories.dart';

/// Without an account the data can only be viewed after the transition
/// time (B-99).
void main() {
  late AppDatabase db;
  late WriteLock lock;
  late ICrudRepository<Contact> contacts;
  late ICrudRepository<Bird> birds;
  late TrashService trash;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    lock = WriteLock();
    final repositories = TestRepositories(db, lock: lock);
    contacts = repositories.contacts;
    birds = repositories.birds;
    trash = TrashService(db, lock: lock);
  });
  tearDown(() async {
    await lock.dispose();
    await db.close();
  });

  test('refuses every change and still reads', () async {
    final contact =
        (await contacts.create(Contact.create().copyWith(lastName: 'Alt')))
            .asValue!
            .value;
    var refused = 0;
    lock
      ..refusals.listen((_) => refused++)
      ..isLocked = true;

    expect((await contacts.create(Contact.create())).isError, isTrue);
    expect(
      (await contacts.update(
        contact.id,
        contact.copyWith(lastName: 'Neu'),
      ))
          .isError,
      isTrue,
    );
    expect((await contacts.delete(contact.id)).isError, isTrue);
    await expectLater(
      trash.trash(TrashKind.contact, contact.id),
      throwsA(isA<RecordsLockedException>()),
    );
    await pumpEventQueue();

    expect(refused, 4);
    expect((await contacts.getAll()).asValue!.value.single.lastName, 'Alt');
    expect((await birds.getAll()).asValue!.value, isEmpty);
  });

  test('allows changes again once unlocked', () async {
    lock.isLocked = true;
    expect((await contacts.create(Contact.create())).isError, isTrue);
    lock.isLocked = false;
    expect((await contacts.create(Contact.create())).isValue, isTrue);
  });
}
