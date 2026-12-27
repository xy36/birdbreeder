import 'package:birdbreeder/features/account/demo/demo_data.dart';
import 'package:birdbreeder/features/account/demo/store_demo_data.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers that the app shows the example Bestand without an account.
///
/// The example lives in the own database of a device that holds nothing
/// else; leaving the demo removes it, so it never reaches an account.
class DemoMode {
  /// Creates the store on [prefs].
  const DemoMode(this.prefs);

  /// The device's preferences.
  final SharedPreferences prefs;

  static const _key = 'demo_mode';

  /// Whether the demo runs.
  bool get isActive => prefs.getBool(_key) ?? false;

  /// Marks the data on this device as the demo, or as the user's own.
  Future<void> setActive({required bool active}) async {
    await (active ? prefs.setBool(_key, true) : prefs.remove(_key));
  }

  /// Fills the empty app with the example Bestand of a breeder called
  /// [lastName], in the language of [texts].
  Future<void> start(
    BirdBreederCubit records, {
    required String lastName,
    required Translations texts,
  }) async {
    // Marked first: an interrupted start must not leave example data that
    // looks like the user's own.
    await setActive(active: true);
    final breeder = await records.addContact(
      Contact.create().copyWith(isAppUser: true, lastName: lastName),
    );
    if (breeder == null) throw const DemoDataException('breeder');
    await storeDemoData(
      records,
      DemoData.build(
        now: DateTime.now(),
        ownerId: breeder.id,
        idPrefix: 'demo-',
        texts: texts,
      ),
    );
  }
}
