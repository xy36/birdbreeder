import 'dart:developer' as developer;

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/contact_extension.dart';
import 'package:birdbreeder/features/account/demo/demo_data.dart';
import 'package:birdbreeder/features/account/demo/store_demo_data.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Development-only entry that fills the app with [DemoData].
///
/// Adds to whatever is already stored instead of replacing it, so it is safe
/// to tap on a device that holds real test data.
class DemoDataCard extends StatefulWidget {
  const DemoDataCard({super.key});

  @override
  State<DemoDataCard> createState() => _DemoDataCardState();
}

class _DemoDataCardState extends State<DemoDataCard> {
  bool _loading = false;

  Future<void> _onTap() async {
    if (!await _confirm() || !mounted) return;
    setState(() => _loading = true);
    final cubit = context.read<BirdBreederCubit>();
    final tr = context.tr.account.demo;
    final data = DemoData.build(
      now: DateTime.now(),
      ownerId: cubit.state.birdBreederResources.contacts.appUser?.id,
      // Unique per load so a second load adds a second set.
      idPrefix: 'd${DateTime.now().millisecondsSinceEpoch.toRadixString(36)}',
      texts: context.tr,
    );
    try {
      await storeDemoData(cubit, data);
      if (mounted) context.snackSuccess(tr.done);
    } on DemoDataException catch (e, s) {
      developer.log(
        'Loading demo data failed',
        name: 'birdbreeder.demo',
        level: 1000,
        error: e,
        stackTrace: s,
      );
      if (mounted) context.snackError(tr.failed);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<bool> _confirm() async {
    final tr = context.tr.account.demo;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.confirm_title),
        content: Text(tr.confirm_body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.tr.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(tr.confirm_action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.demo;
    return AccountCard(
      child: AccountRow(
        badge: const AccountIconBadge(icon: AppIcons.scienceOutlined),
        title: tr.title,
        subtitle: Text(tr.subtitle),
        trailing: _loading
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(AppIcons.chevronRight),
        onTap: _loading ? null : _onTap,
      ),
    );
  }
}
