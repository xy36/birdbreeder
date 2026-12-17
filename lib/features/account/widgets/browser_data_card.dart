import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/services/platform/browser_data/browser_data.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Web only: wipes this browser's data, photos and settings.
///
/// The reset itself runs on the next start, before anything opens the data.
class BrowserDataCard extends StatelessWidget {
  const BrowserDataCard({super.key});

  Future<void> _onTap(BuildContext context) async {
    final tr = context.tr.account.browser_data;
    final error = Theme.of(context).colorScheme.error;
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
            style: FilledButton.styleFrom(backgroundColor: error),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(tr.confirm_action),
          ),
        ],
      ),
    );
    if (confirmed ?? false) scheduleBrowserReset();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.browser_data;
    return AccountCard(
      child: AccountRow(
        badge: const AccountIconBadge(icon: AppIcons.resetData),
        title: tr.title,
        subtitle: Text(tr.subtitle),
        trailing: const Icon(AppIcons.chevronRight),
        onTap: () => _onTap(context),
      ),
    );
  }
}
