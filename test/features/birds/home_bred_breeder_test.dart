import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/authentication/local_authentication_service.dart';
import 'package:birdbreeder/services/database/app_database.dart' as local_db;
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../fixtures/test_repositories.dart';

/// Who a new bird names as its breeder once it is saved.
void main() {
  late local_db.AppDatabase db;
  late BirdBreederCubit records;
  late BirdCubit form;
  late String me;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = local_db.AppDatabase.forTesting(NativeDatabase.memory());
    final repositories = TestRepositories(db);
    records = BirdBreederCubit(
      repositories.pairs,
      repositories.birds,
      repositories.contacts,
      repositories.colors,
      repositories.cages,
      repositories.species,
      repositories.broods,
      repositories.eggs,
      repositories.finances,
      repositories.financeCategories,
      repositories.images,
      repositories.health,
    );
    s1
      ..registerSingleton<SharedPreferences>(
        await SharedPreferences.getInstance(),
      )
      ..registerSingleton<IAuthenticationService>(LocalAuthenticationService())
      ..registerSingleton<BirdBreederCubit>(records);
    final contact = await repositories.contacts
        .create(Contact.create().copyWith(lastName: 'Ich', isAppUser: true));
    me = contact.asValue!.value.id;
    await records.initialLoad();
    form = BirdCubit(records, initialBird: null);
  });
  tearDown(() async {
    await form.close();
    await s1.reset();
    await records.close();
    await db.close();
  });

  Future<String?> savedBreeder() async {
    await form.save();
    return records.state.birdBreederResources.birds.single.breederId;
  }

  test('a home-bred bird names the user', () async {
    form.homeBred = true;
    expect(form.state.bird, form.initialBird, reason: 'nothing to discard');
    expect(await savedBreeder(), me);
  });

  test('another breeder stays', () async {
    final other =
        await records.addContact(Contact.create().copyWith(lastName: 'Meier'));
    form.homeBred = true;
    await form.changeBird(form.state.bird.copyWith(breederId: other!.id));
    expect(await savedBreeder(), other.id);
  });

  test('a bought bird has no known breeder', () async {
    expect(await savedBreeder(), isNull);
  });
}
