import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:flutter_test/flutter_test.dart';

import '../features/bird_passport/passport_test_buyer.dart';

void main() {
  test('a contact without or with an unknown title still loads', () async {
    final device = PassportTestBuyer();
    addTearDown(device.database.close);
    await device.database.customStatement(
      "INSERT INTO contacts (id, first_name) VALUES ('a', 'Anna')",
    );
    await device.database.customStatement(
      "INSERT INTO contacts (id, first_name, title) VALUES ('b', 'Ben', 'dr')",
    );
    await device.database.customStatement(
      "INSERT INTO contacts (id, first_name, title) VALUES ('c', 'Cleo', 'ms')",
    );

    final contacts = {
      for (final c in await device.all(device.repositories.contacts)) c.id: c,
    };

    expect(contacts['a']?.title, isNull);
    expect(contacts['b']?.title, isNull);
    expect(contacts['c']?.title, ContactTitle.ms);
  });
}
