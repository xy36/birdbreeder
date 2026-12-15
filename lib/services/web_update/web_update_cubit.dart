import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

/// Notices when a newer web app was deployed (B-82).
///
/// Flutter writes `version.json` with every web build. The cubit remembers
/// the version it started with, looks again every [interval] and when the
/// tab returns to the foreground, and emits `true` once the deployed one
/// differs. Reloading is left to the user, so nothing typed gets lost.
class WebUpdateCubit extends Cubit<bool> {
  /// Creates the cubit; [start] sets it going.
  WebUpdateCubit({
    http.Client? client,
    Uri? versionUrl,
    this.interval = const Duration(minutes: 30),
  })  : _client = client ?? http.Client(),
        _versionUrl = versionUrl ?? Uri.base.resolve('version.json'),
        super(false);

  final http.Client _client;
  final Uri _versionUrl;

  /// Time between checks.
  final Duration interval;

  String? _running;
  Timer? _timer;
  AppLifecycleListener? _lifecycle;

  /// Reads the running version and starts checking, following the app's
  /// lifecycle unless [followLifecycle] is false.
  Future<void> start({bool followLifecycle = true}) async {
    _running = await _deployed();
    _timer = Timer.periodic(interval, (_) => unawaited(check()));
    if (followLifecycle) {
      _lifecycle = AppLifecycleListener(onResume: () => unawaited(check()));
    }
  }

  /// Compares the deployed version with the running one.
  Future<void> check() async {
    if (state || isClosed) return;
    final deployed = await _deployed();
    if (isClosed) return;
    if (_running == null) {
      _running = deployed;
    } else if (deployed != null && deployed != _running) {
      emit(true);
    }
  }

  /// The deployed version, or `null` while it cannot be read.
  Future<String?> _deployed() async {
    try {
      final response = await _client.get(
        // The query keeps caches from answering with the old file.
        _versionUrl.replace(
          queryParameters: {
            't': '${DateTime.now().millisecondsSinceEpoch}',
          },
        ),
      );
      if (response.statusCode != 200) return null;
      final json = jsonDecode(response.body);
      if (json is! Map) return null;
      return '${json['version']}+${json['build_number']}';
    } on Object catch (error) {
      developer.log(
        'Reading version.json failed',
        name: 'birdbreeder.web_update',
        level: 800,
        error: error,
      );
      return null;
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    _lifecycle?.dispose();
    return super.close();
  }
}
