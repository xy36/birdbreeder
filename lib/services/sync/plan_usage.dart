import 'dart:developer' as developer;

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_usage.freezed.dart';

/// The account's plan and how much of it the Bestand uses (B-07, B-08).
@freezed
abstract class PlanUsage with _$PlanUsage {
  /// Creates the usage.
  const factory PlanUsage({
    required String plan,
    required int activeBirds,
    int? maxActiveBirds,
    DateTime? graceEndsAt,
    @Default(false) bool paused,
  }) = _PlanUsage;

  const PlanUsage._();

  /// Reads the answer of `get_my_workspace`.
  factory PlanUsage.fromWorkspace(Map<String, dynamic> json) {
    final limits = json['limits'] as Map<String, dynamic>?;
    final usage = json['usage'] as Map<String, dynamic>?;
    final graceEndsAt = json['grace_ends_at'] as String?;
    return PlanUsage(
      plan: json['plan'] as String? ?? 'free',
      activeBirds: (usage?['active_birds'] as num?)?.toInt() ?? 0,
      maxActiveBirds: (limits?['max_active_birds'] as num?)?.toInt(),
      graceEndsAt: graceEndsAt == null ? null : DateTime.parse(graceEndsAt),
      paused: json['sync_paused'] as bool? ?? false,
    );
  }

  /// Whether the Bestand has more active birds than the plan allows.
  bool get overLimit => maxActiveBirds != null && activeBirds > maxActiveBirds!;
}

/// Loads the account's [PlanUsage]; `null` while no device linked a Bestand.
typedef PlanUsageLoader = Future<PlanUsage?> Function();

/// Holds the account's plan usage for the account page.
class PlanUsageCubit extends Cubit<PlanUsage?> {
  /// Creates the cubit that reads the usage through the given loader.
  PlanUsageCubit(this._load) : super(null);

  final PlanUsageLoader _load;

  /// Reads the usage again; a failure keeps what is shown.
  Future<void> refresh() async {
    try {
      final usage = await _load();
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
