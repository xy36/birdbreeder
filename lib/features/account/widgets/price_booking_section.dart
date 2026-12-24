import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/finances/price_booking/price_booking_prompt.dart';
import 'package:birdbreeder/services/injection.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Row that switches the question whether to book a bird's price.
class PriceBookingSection extends StatefulWidget {
  /// Creates the row.
  const PriceBookingSection({super.key});

  @override
  State<PriceBookingSection> createState() => _PriceBookingSectionState();
}

class _PriceBookingSectionState extends State<PriceBookingSection> {
  final _prompt = PriceBookingPrompt(s1<SharedPreferences>());

  Future<void> _setEnabled(bool enabled) async {
    await _prompt.setEnabled(enabled: enabled);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.account.price_booking;
    return MergeSemantics(
      child: AccountRow(
        badge: const AccountIconBadge(icon: AppIcons.menuFinances),
        title: tr.title,
        subtitle: Text(tr.subtitle),
        trailing: Switch(value: _prompt.enabled, onChanged: _setEnabled),
      ),
    );
  }
}
