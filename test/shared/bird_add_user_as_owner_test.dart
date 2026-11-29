import 'package:birdbreeder/core/extensions/birds_extension.dart';
import 'package:birdbreeder/models/bird/entity/bird.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/authentication/i_authentication_service.dart';
import 'package:birdbreeder/services/authentication/local_authentication_service.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:flutter_test/flutter_test.dart';

import '../export/seeded_resources.dart';

void main() {
  setUp(() {
    s1.registerSingleton<IAuthenticationService>(
      LocalAuthenticationService(),
    );
  });

  tearDown(s1.reset);

  test('local mode falls back to the app-user contact', () {
    registerSeededResources(
      exportTestResources(
        contacts: [
          Contact.create().copyWith(id: 'other'),
          Contact.create().copyWith(id: 'me', isAppUser: true),
        ],
      ),
    );

    expect(Bird.create().addUserAsOwner().ownerId, 'me');
  });

  test('leaves the owner empty when no app user exists yet', () {
    registerSeededResources(exportTestResources());

    expect(Bird.create().addUserAsOwner().ownerId, isNull);
  });
}
