import 'dart:developer' as developer;

import 'package:birdbreeder/services/sync/bird_limit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_usage.freezed.dart';

/// The account's plan and how much of it the Bestand uses (B-07, B-96).
@freezed
abstract class PlanUsage with _$PlanUsage {
  /// Creates the usage.
  const factory PlanUsage({
    required String plan,
    required int activeBirds,
    int? maxActiveBirds,
  }) = _PlanUsage;

  const PlanUsage._();

  /// Reads the answer of `get_my_workspace`.
  factory PlanUsage.fromWorkspace(Map<String, dynamic> json) {
    final limits = json['limits'] as Map<String, dynamic>?;
    final usage = json['usage'] as Map<String, dynamic>?;
    return PlanUsage(
      plan: json['plan'] as String? ?? 'free',
      activeBirds: (usage?['active_birds'] as num?)?.toInt() ?? 0,
      maxActiveBirds: (limits?['max_active_birds'] as num?)?.toInt(),
    );
  }

  /// Whether the plan allows no further active bird.
  bool get limitReached =>
      maxActiveBirds != null && activeBirds >= maxActiveBirds!;
}

/// Loads the account's [PlanUsage]; `null` while no device linked a Bestand.
typedef PlanUsageLoader = Future<PlanUsage?> Function();

/// Holds the account's plan usage for the account page.
class PlanUsageCubit extends Cubit<PlanUsage?> {
  /// Creates the cubit that reads the usage through the given loader and
  /// keeps the bird limit in [limit] for when the device is offline.
  PlanUsageCubit(this._load, {this.limit}) : super(null);

  final PlanUsageLoader _load;

  /// Remembers the bird limit of the last answer.
  final BirdLimit? limit;

  /// Reads the usage again; a failure keeps what is shown.
  Future<void> refresh() async {
    try {
      final usage = await _load();
      if (usage != null) await limit?.save(usage.maxActiveBirds);
      if (!isClosed) emit(usage);
    } on Object catch (error, stackTrace) {
      // Offline: the last known usage stays on screen.
      developer.log(
        'Reading the plan usage failed',
        name: 'birdbreeder.sync',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
