@Tags(['supabase'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import 'convergence.dart';

/// Convergence runs against the local Supabase (B-75, gate G1 K1).
///
/// Needs `SUPABASE_URL` and `SUPABASE_ANON_KEY`. Pull requests run 50 short
/// runs; the nightly workflow sets `CONVERGENCE_RUNS=5000`.
/// `CONVERGENCE_SEED` replays one run.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final env = Platform.environment;
  final url = env['SUPABASE_URL'];
  final anonKey = env['SUPABASE_ANON_KEY'];
  final replay = int.tryParse(env['CONVERGENCE_SEED'] ?? '');
  final runs = int.tryParse(env['CONVERGENCE_RUNS'] ?? '') ?? 50;
  final steps = int.tryParse(env['CONVERGENCE_STEPS'] ?? '') ?? 40;

  test(
    'devices converge through the server in $runs random runs',
    () async {
      final signup = await http.post(
        Uri.parse('$url/auth/v1/signup'),
        headers: {'apikey': anonKey!, 'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': 'convergence-${const Uuid().v4()}@example.com',
          'password': 'prototype-${const Uuid().v4()}',
        }),
      );
      expect(signup.statusCode, 200, reason: signup.body);
      final transport = SupabaseRpcTransport(
        baseUrl: url!,
        anonKey: anonKey,
        accessToken: () async =>
            (jsonDecode(signup.body) as Map)['access_token'] as String,
      );
      final seeds = replay != null ? [replay] : List.generate(runs, (i) => i);
      for (final seed in seeds) {
        final workspaceId = const Uuid().v7();
        await transport.link(workspaceId);
        final failure = await ConvergenceScenario(
          seed: seed,
          steps: steps,
          transport: transport,
          workspaceId: workspaceId,
        ).run();
        expect(failure, isNull, reason: 'replay with CONVERGENCE_SEED=$seed');
      }
    },
    skip: url == null || anonKey == null
        ? 'SUPABASE_URL and SUPABASE_ANON_KEY are not set'
        : null,
    timeout: const Timeout(Duration(hours: 3)),
  );
}
