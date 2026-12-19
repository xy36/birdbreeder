import 'package:birdbreeder/services/sync/sync_linker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'link_fixtures.dart';

void main() {
  late LinkAccount account;
  late List<LinkDevice> devices;

  Future<LinkDevice> device() async {
    SharedPreferences.setMockInitialValues({});
    final d = LinkDevice(account, await SharedPreferences.getInstance());
    devices.add(d);
    return d;
  }

  setUp(() {
    account = LinkAccount();
    devices = [];
  });
  tearDown(() async {
    for (final d in devices) {
      await d.close();
    }
  });

  test('the first device uploads its Bestand under its own id', () async {
    final phone = await device();
    await phone.breeder('anna', birds: 2);

    expect(
      await phone.linker.plan(),
      const LinkPlan.upload(activeBirds: 2, records: 3, birdLimit: 10),
    );
    final progress = <int>[];
    await phone.linker
        .upload('u1', onProgress: (sent, _) => progress.add(sent));

    expect(account.bestand, await phone.workspace.id());
    expect(
      account.rows.rows(account.bestand!, 'birds').keys,
      unorderedEquals(['anna-0', 'anna-1']),
    );
    expect(progress.last, 3);
    expect(phone.linker.link.linkedUser, 'u1');
    expect(phone.backups, 1);
  });

  test('a Bestand over the free limit is not uploaded (B-06)', () async {
    account.limit = 1;
    final phone = await device();
    await phone.breeder('anna', birds: 2);

    await expectLater(
      phone.linker.upload('u1'),
      throwsA(isA<LinkOverLimitException>()),
    );
    expect(account.bestand, isNull);
    expect(phone.linker.link.linkedUser, isNull);
  });

  test('a further device takes over the Bestand after a backup (B-17)',
      () async {
    final phone = await device();
    await phone.breeder('anna', birds: 2);
    await phone.linker.upload('u1');
    final tablet = await device();
    await tablet.breeder('tablet', birds: 1);

    expect(await tablet.linker.plan(), const LinkPlan.adopt(localRecords: 2));
    await tablet.linker.adopt('u1');

    expect(await tablet.ids('birds'), ['anna-0', 'anna-1']);
    expect(await tablet.ids('contacts'), ['me-anna']);
    expect(await tablet.workspace.id(), account.bestand);
    expect(tablet.backups, 1);
    expect(tablet.linker.link.linkedUser, 'u1');
  });

  test('an empty Bestand of the account takes the local data', () async {
    account.bestand = 'from-a-transfer';
    final tablet = await device();
    await tablet.breeder('tablet', birds: 1);

    expect(await tablet.linker.plan(), isA<LinkUpload>());
    await tablet.linker.upload('u1');

    expect(await tablet.workspace.id(), 'from-a-transfer');
    expect(account.rows.rows('from-a-transfer', 'birds').keys, ['tablet-0']);
  });

  group('merging a further device (#132)', () {
    late LinkDevice tablet;

    setUp(() async {
      final phone = await device();
      await phone.breeder('anna', birds: 2);
      await phone.linker.upload('u1');
      tablet = await device();
      await tablet.breeder('tablet', birds: 1);
      final ws = await tablet.workspace.id();
      await tablet.db.customStatement(
        'INSERT INTO birds (id, ringnumber, owner, father, workspace_id) '
        "VALUES ('tablet-new', 'NL-9', 'me-tablet', 'tablet-0', ?)",
        [ws],
      );
    });

    test('the preview changes nothing', () async {
      final preview = await tablet.linker.previewMerge();

      expect(preview.counts.added, {'birds': 1});
      expect(preview.counts.matched, {'contacts': 1, 'birds': 1});
      expect(preview.activeBirds, 3);
      expect(await tablet.ids('birds'), ['tablet-0', 'tablet-new']);
      expect(await tablet.workspace.id(), isNot(account.bestand));
      expect(tablet.linker.link.linkedUser, isNull);
      expect(tablet.backups, 0);
    });

    test('adds the new records under the account records they match', () async {
      await tablet.linker.merge('u1');

      expect(await tablet.ids('birds'), ['anna-0', 'anna-1', 'tablet-new']);
      final added = await tablet.db
          .customSelect(
            "SELECT father, owner, workspace_id FROM birds WHERE id = 'tablet-new'",
          )
          .getSingle();
      expect(added.data, {
        'father': 'anna-0',
        'owner': 'me-anna',
        'workspace_id': account.bestand,
      });
      expect(
        account.rows.rows(account.bestand!, 'birds')['tablet-new']?['father'],
        'anna-0',
      );
      expect(await tablet.workspace.id(), account.bestand);
      expect(tablet.linker.link.linkedUser, 'u1');
      expect(tablet.backups, 1);
    });

    test('refuses a merge over the plan limit and changes nothing', () async {
      account.limit = 2;

      await expectLater(
        tablet.linker.merge('u1'),
        throwsA(isA<LinkOverLimitException>()),
      );
      expect(await tablet.ids('birds'), ['tablet-0', 'tablet-new']);
      expect(tablet.linker.link.linkedUser, isNull);
    });
  });

  test('reloading drops records the server purged meanwhile', () async {
    final phone = await device();
    await phone.breeder('anna', birds: 2);
    await phone.linker.upload('u1');
    final tablet = await device();
    await tablet.linker.adopt('u1');
    account.rows.purge(account.bestand!, 'birds', 'anna-0');

    await tablet.linker.reload('u1');

    expect(await tablet.ids('birds'), ['anna-1']);
    expect(tablet.linker.link.linkedUser, 'u1');
  });

  test('detaching keeps the data under a new Bestand (B-18)', () async {
    final phone = await device();
    await phone.breeder('anna', birds: 1);
    await phone.linker.upload('u1');
    final before = await phone.workspace.id();

    await phone.linker.detach();

    expect(await phone.workspace.id(), isNot(before));
    expect(await phone.ids('birds'), ['anna-0']);
    final moved = await phone.db
        .customSelect('SELECT DISTINCT workspace_id FROM birds')
        .get();
    expect(
      moved.single.read<String>('workspace_id'),
      await phone.workspace.id(),
    );
    expect(phone.linker.link.linkedUser, isNull);
  });

  test('removing empties the device (B-18)', () async {
    final phone = await device();
    await phone.breeder('anna', birds: 1);
    await phone.linker.upload('u1');

    await phone.linker.remove();

    expect(await phone.ids('birds'), isEmpty);
    expect(await phone.ids('contacts'), isEmpty);
    expect(phone.linker.link.linkedUser, isNull);
    expect(account.rows.rows(account.bestand!, 'birds'), isNotEmpty);
  });
}
