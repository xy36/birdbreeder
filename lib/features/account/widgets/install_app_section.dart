import 'dart:async';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/services/platform/install/app_install.dart'
    as platform;
import 'package:birdbreeder/services/platform/install/install_way.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:flutter/foundation.dart';

/// Web only: offers to install the app on this device.
///
/// Opens the browser's own dialog where there is one and explains the steps
/// elsewhere. Shows nothing in the native apps and once installed.
class InstallAppSection extends StatelessWidget {
  /// Creates the section; tests pass their own [way] and [prompt].
  const InstallAppSection({super.key, this.way, this.prompt});

  /// How the app can be installed, null for not at all.
  final ValueListenable<InstallWay?>? way;

  /// Opens the browser's dialog.
  final Future<void> Function()? prompt;

  void _onTap(BuildContext context, InstallWay way) {
    if (way == InstallWay.prompt) {
      unawaited((prompt ?? platform.promptInstall)());
      return;
    }
    unawaited(
      showDialog<void>(
        context: context,
        builder: (_) => _InstallSteps(way: way),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.install;
    return ValueListenableBuilder(
      valueListenable: way ?? platform.installWay,
      builder: (context, way, _) => way == null
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.only(top: 8),
              child: AccountCard(
                child: AccountRow(
                  badge: const AccountIconBadge(icon: AppIcons.installApp),
                  title: tr.title,
                  subtitle: Text(tr.subtitle),
                  trailing: const Icon(AppIcons.chevronRight),
                  onTap: () => _onTap(context, way),
                ),
              ),
            ),
    );
  }
}

class _InstallSteps extends StatelessWidget {
  const _InstallSteps({required this.way});

  final InstallWay way;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.install;
    final theme = Theme.of(context);
    final (List<String> steps, String? note) = switch (way) {
      InstallWay.iosShare => (tr.steps_ios, tr.note_sign_in),
      InstallWay.macSafari => (tr.steps_mac, tr.note_sign_in),
      InstallWay.androidMenu => (tr.steps_android, tr.note_installed),
      InstallWay.desktopMenu || InstallWay.prompt => (
          tr.steps_desktop,
          tr.note_installed
        ),
      InstallWay.otherBrowser => (const [], null),
    };
    return AlertDialog(
      title: Text(tr.title),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (steps.isEmpty) Text(tr.other_browser),
              for (final (index, step) in steps.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 24, child: Text('${index + 1}.')),
                      Expanded(child: Text(step)),
                    ],
                  ),
                ),
              if (note != null)
                Text(
                  note,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
      ],
    );
  }
}
