import 'package:birdbreeder/features/reminders/domain/breeding_reminders.dart';
import 'package:birdbreeder/i18n/strings.g.dart';
import 'package:birdbreeder/models/bird/sex_enum.dart';
import 'package:birdbreeder/models/bird_breeder_resources.dart';
import 'package:birdbreeder/models/breeding/entity/breeding_pair.dart';

/// Title and text of the notification for one [ReminderDigest].
typedef ReminderMessage = ({String title, String body});

/// Writes the notification text for a day's reminders.
///
/// One line per task and pair, so three eggs of the same clutch hatching on
/// the same day read as one line ("Eggs 1, 2, 3") rather than three.
abstract final class ReminderMessages {
  /// The message for [digest], in the language of [tr].
  static ReminderMessage of(
    ReminderDigest digest,
    Translations tr,
    BirdBreederResources resources,
  ) {
    final rings = {for (final b in resources.birds) b.id: b.ringNumber};
    final lines = <String>[];
    for (final kind in ReminderKind.values) {
      final ofKind = digest.reminders.where((r) => r.kind == kind);
      final byPair = <String?, List<int>>{};
      final pairs = <String?, BreedingPair?>{};
      for (final reminder in ofKind) {
        (byPair[reminder.pair?.id] ??= []).add(reminder.egg.number);
        pairs[reminder.pair?.id] = reminder.pair;
      }
      for (final MapEntry(key: pairId, value: numbers) in byPair.entries) {
        numbers.sort();
        lines.add(
          tr.reminders.line(
            Task: _label(kind, tr),
            Pair: _pairLabel(pairs[pairId], rings),
            Eggs: tr.reminders.eggs(
              count: numbers.length,
              Numbers: numbers.join(', '),
            ),
          ),
        );
      }
    }
    final count = digest.reminders.length;
    return (
      title: tr.reminders.title(count: count, Count: count),
      body: lines.join('\n'),
    );
  }

  static String _label(ReminderKind kind, Translations tr) => switch (kind) {
        ReminderKind.candling => tr.reminders.kind.candling,
        ReminderKind.hatch => tr.reminders.kind.hatch,
        ReminderKind.ringing => tr.reminders.kind.ringing,
        ReminderKind.fledge => tr.reminders.kind.fledge,
      };

  static String _pairLabel(BreedingPair? pair, Map<String, String?> rings) {
    if (pair == null) return '—';
    final father = rings[pair.fatherId] ?? '?';
    final mother = rings[pair.motherId] ?? '?';
    return '${Sex.male.symbol} $father × ${Sex.female.symbol} $mother';
  }
}
