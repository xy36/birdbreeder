import 'package:birdbreeder/features/bird_passport/data/passport_codec.dart';
import 'package:birdbreeder/features/bird_passport/domain/passport_import_plan.dart';
import 'package:birdbreeder/features/bird_passport/presentation/cubit/passport_import_cubit.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:flutter_test/flutter_test.dart';

import 'passport_test_buyer.dart';

void main() {
  late PassportTestBuyer buyer;
  late BirdBreederResources current;

  setUp(() async {
    buyer = PassportTestBuyer();
    current = await buyer.resources();
  });
  tearDown(() => buyer.database.close());

  PassportImportCubit cubit({List<int>? file, bool hasRoom = true}) =>
      PassportImportCubit(
        hasRoom: () => hasRoom,
        pickFile: () async => file,
        resources: () => current,
        ownContactId: () => null,
        importer: buyer.importer,
      );

  test('a file that is no passport shows the problem', () async {
    final subject = cubit(file: [1, 2, 3]);
    await subject.choose();
    expect(
      subject.state,
      const PassportImportState.problem(PassportProblem.notAPassport),
    );
  });

  test('cancelling the file picker keeps the start screen', () async {
    final subject = cubit();
    await subject.choose();
    expect(subject.state, const PassportImportState.idle());
  });

  test('a full plan keeps the preview and imports nothing (B-96)', () async {
    final subject = cubit(file: await sellerFile(), hasRoom: false);
    final events = <PassportImportEvent>[];
    final listener = subject.presentation.listen(events.add);
    addTearDown(listener.cancel);
    await subject.choose();
    await subject.confirm();
    await Future<void>.delayed(Duration.zero);

    expect(events, [const PassportImportEvent.limitReached()]);
    expect(subject.state, isA<PassportImportPreview>());
    expect((await buyer.resources()).birds, isEmpty);
  });

  test('a passport previews with a new seller and imports on confirm',
      () async {
    final subject = cubit(file: await sellerFile());
    final events = <PassportImportEvent>[];
    final listener = subject.presentation.listen(events.add);

    await subject.choose();
    final preview = subject.state as PassportImportPreview;
    expect(preview.choices.seller, const NewSellerContact());

    await subject.confirm();
    await Future<void>.delayed(Duration.zero);
    expect(events.single, isA<PassportImported>());
    expect(await buyer.all(buyer.repositories.birds), hasLength(15));
    await listener.cancel();
  });

  test('a passport that was already imported is not imported twice', () async {
    final file = await sellerFile();
    await buyer.import(file);
    current = await buyer.resources();

    final subject = cubit(file: file);
    await subject.choose();
    expect(
      (subject.state as PassportImportPreview).plan.isAlreadyImported,
      isTrue,
    );
    await subject.confirm();
    expect(await buyer.all(buyer.repositories.birds), hasLength(15));
  });
}
