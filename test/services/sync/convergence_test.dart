import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';

import 'convergence.dart';
import 'fake_sync_server.dart';

/// Convergence runs against the in-memory server (B-75).
///
/// `CONVERGENCE_SEED` replays a single failing run; `CONVERGENCE_RUNS` and
/// `CONVERGENCE_STEPS` change the amount.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final env = Platform.environment;
  final replay = int.tryParse(env['CONVERGENCE_SEED'] ?? '');
  final runs = int.tryParse(env['CONVERGENCE_RUNS'] ?? '') ?? 50;
  final steps = int.tryParse(env['CONVERGENCE_STEPS'] ?? '') ?? 40;

  test(
    'devices converge in $runs random runs',
    () async {
      for (final seed
          in replay != null ? [replay] : List.generate(runs, (i) => i)) {
        final failure = await ConvergenceScenario(
          seed: seed,
          steps: steps,
          transport: FakeSyncServer(),
          workspaceId: 'ws-$seed',
        ).run();
        expect(failure, isNull, reason: 'replay with CONVERGENCE_SEED=$seed');
      }
    },
    timeout: const Timeout(Duration(minutes: 30)),
  );
}
