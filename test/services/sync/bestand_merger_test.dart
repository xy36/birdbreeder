import 'package:birdbreeder/services/sync/bestand_merger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches by id first, then by content key', () {
    final plan = BestandMerger(
      local: {
        'species': [
          {'id': 's-local', 'name': ' kanarienvogel '},
        ],
        'birds': [
          {'id': 'same', 'ringnumber': 'X-1', 'species': null},
          {'id': 'b-local', 'ringnumber': 'DE-7', 'species': 's-local'},
          {'id': 'b-other', 'ringnumber': 'DE-7', 'species': null},
        ],
      },
      server: {
        'species': [
          {'id': 's-server', 'name': 'Kanarienvogel', 'deleted': null},
        ],
        'birds': [
          {'id': 'same', 'ringnumber': 'X-2', 'deleted': null},
          {
            'id': 'b-server',
            'ringnumber': 'de-7',
            'species': 's-server',
            'deleted': null,
          },
        ],
      },
    ).plan();

    expect(plan.counts.matched, {'species': 1, 'birds': 2});
    expect(plan.counts.added, {'birds': 1});
    expect(plan.inserts['birds']!.single['id'], 'b-other');
    expect(plan.counts.differing, 1);
  });

  test('points references of new records at the matched records', () {
    final plan = BestandMerger(
      local: {
        'contacts': [
          {'id': 'me-local', 'is_app_user': 1, 'first_name': 'Tom'},
        ],
        'birds': [
          {'id': 'dad', 'ringnumber': 'A-1', 'owner': 'me-local'},
          {
            'id': 'kid',
            'ringnumber': 'A-2',
            'father': 'dad',
            'owner': 'me-local',
          },
        ],
        'bird_images': [
          {'id': 'img', 'bird': 'kid', 'hash': 'h'},
        ],
      },
      server: {
        'contacts': [
          {'id': 'me', 'is_app_user': 1, 'first_name': 'Anna', 'deleted': null},
        ],
        'birds': [
          {'id': 'dad-server', 'ringnumber': 'a-1', 'deleted': null},
        ],
      },
    ).plan();

    final kid = plan.inserts['birds']!.single;
    expect(kid['father'], 'dad-server');
    expect(kid['owner'], 'me');
    expect(plan.inserts['bird_images']!.single['bird'], 'kid');
  });

  test('a trashed account record matches only by id', () {
    final plan = BestandMerger(
      local: {
        'cages': [
          {'id': 'c1', 'name': 'Voliere'},
        ],
      },
      server: {
        'cages': [
          {'id': 'c2', 'name': 'Voliere', 'deleted': 1},
        ],
      },
    ).plan();

    expect(plan.counts.added, {'cages': 1});
  });
}
