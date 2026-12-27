import 'package:birdbreeder/features/birds/presentation/add_or_edit/cubit/bird_cubit.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/models/egg/entity/egg.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/authentication/local_authentication_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../export/seeded_resources.dart';

/// What an egg fills into a new bird, and what goes again with it.
void main() {
  late BirdCubit form;
  Bird bird() => form.state.bird;

  final ringed = Egg(
    id: 'ringed',
    broodId: 'brood-1',
    number: 1,
    laidAt: DateTime(2026, 3),
    hatchedAt: DateTime(2026, 3, 20),
    fledgedAt: DateTime(2026, 4, 20),
    ringnumber: 'DE-1',
    colorId: 'blue',
  );
  final plain = Egg(
    id: 'plain',
    broodId: 'brood-2',
    number: 1,
    laidAt: DateTime(2026, 5),
    hatchedAt: DateTime(2026, 5, 20),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    s1
      ..registerSingleton<SharedPreferences>(
        await SharedPreferences.getInstance(),
      )
      ..registerSingleton<IAuthenticationService>(LocalAuthenticationService());
    registerSeededResources(
      exportTestResources(
        contacts: [
          Contact.create().copyWith(id: 'me', lastName: 'Ich', isAppUser: true),
          Contact.create().copyWith(id: 'other', lastName: 'Nachbar'),
        ],
      ),
    );
    form = BirdCubit(s1<BirdBreederCubit>(), initialBird: null);
  });
  tearDown(() async {
    await form.close();
    await s1.reset();
  });

  test('the user is the breeder, even for a bird of someone else', () async {
    await form.changeBird(bird().copyWith(ownerId: 'other'));
    form.takeFromEgg(ringed);
    expect(bird().ownerId, 'other');
    expect(bird().breederId, 'me');
    expect(bird().ringNumber, 'DE-1');
  });

  test('another egg replaces what the first one filled in', () {
    form
      ..takeFromEgg(ringed)
      ..takeFromEgg(plain);
    expect(bird().broodId, 'brood-2');
    expect(bird().ringNumber, isNull);
    expect(bird().colorId, isNull);
    expect(bird().fledgedAt, isNull);
    expect(bird().bornAt, plain.hatchedAt);
  });

  test('what the user entered stays when the egg changes', () async {
    await form.changeBird(bird().copyWith(cageId: 'cage'));
    form.takeFromEgg(ringed);
    await form.changeBird(bird().copyWith(ringNumber: 'DE-9'));
    form
      ..takeFromEgg(ringed)
      ..takeFromEgg(plain);
    expect(bird().ringNumber, 'DE-9');
    expect(bird().cageId, 'cage');
  });

  test('a bird that turns out to be bought keeps nothing of the egg', () {
    final empty = bird();
    form
      ..takeFromEgg(ringed)
      ..takeFromEgg(plain)
      ..discardEgg();
    expect(bird(), empty);
    expect(form.sourceEgg, isNull);
  });

  test('switching to manual parents keeps the values', () {
    form
      ..takeFromEgg(ringed)
      ..takeFromEgg(null);
    expect(form.sourceEgg, isNull);
    expect(bird().ringNumber, 'DE-1');

    form.discardEgg();
    expect(bird().ringNumber, isNull);
    expect(bird().breederId, isNull);
  });
}
