import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/widgets/account_ui.dart';
import 'package:birdbreeder/features/reminders/cubit/reminder_settings_cubit.dart';
import 'package:birdbreeder/features/reminders/domain/reminder_settings.dart';
import 'package:birdbreeder/shared/icons.dart';

/// Card for switching the daily breeding reminder on and choosing what it
/// covers and when it arrives.
class RemindersSection extends StatelessWidget {
  /// Creates the reminder settings card.
  const RemindersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.reminders.settings;
    return BlocBuilder<ReminderSettingsCubit, ReminderSettings>(
      builder: (context, settings) {
        final cubit = context.read<ReminderSettingsCubit>();
        void update(ReminderSettings next) => cubit.update(next);
        return AccountCard(
          child: Column(
            children: [
              AccountRow(
                badge: const AccountIconBadge(icon: AppIcons.reminders),
                title: tr.enabled_title,
                subtitle: Text(tr.enabled_subtitle),
                trailing: Switch(
                  value: settings.enabled,
                  onChanged: (enabled) => _setEnabled(context, enabled),
                ),
                showDivider: settings.enabled,
              ),
              if (settings.enabled) ...[
                _TimeRow(settings: settings, onChanged: update),
                _TaskRow(
                  icon: AppIcons.reminderCandling,
                  title: context.tr.reminders.kind.candling,
                  hint: tr.candling_day(Day: settings.candlingDay),
                  enabled: settings.candling,
                  onEnabled: (on) => update(settings.copyWith(candling: on)),
                  day: settings.candlingDay,
                  onDay: (day) => update(settings.copyWith(candlingDay: day)),
                ),
                _TaskRow(
                  icon: AppIcons.hatchExpected,
                  title: context.tr.reminders.kind.hatch,
                  hint: tr.hatch_hint,
                  enabled: settings.hatch,
                  onEnabled: (on) => update(settings.copyWith(hatch: on)),
                ),
                _TaskRow(
                  icon: AppIcons.ringNumber,
                  title: context.tr.reminders.kind.ringing,
                  hint: tr.ringing_day(Day: settings.ringingDay),
                  enabled: settings.ringing,
                  onEnabled: (on) => update(settings.copyWith(ringing: on)),
                  day: settings.ringingDay,
                  onDay: (day) => update(settings.copyWith(ringingDay: day)),
                ),
                _TaskRow(
                  icon: AppIcons.eggStatusFledged,
                  title: context.tr.reminders.kind.fledge,
                  hint: tr.fledge_hint,
                  enabled: settings.fledge,
                  onEnabled: (on) => update(settings.copyWith(fledge: on)),
                  isLast: true,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _setEnabled(BuildContext context, bool enabled) async {
    final denied = context.tr.reminders.settings.permission_denied;
    final cubit = context.read<ReminderSettingsCubit>();
    final switched = await cubit.setEnabled(enabled: enabled);
    if (!switched && context.mounted) context.snackError(denied);
  }
}

/// Row showing the time of day the reminder arrives; tap to change it.
class _TimeRow extends StatelessWidget {
  const _TimeRow({required this.settings, required this.onChanged});

  final ReminderSettings settings;
  final ValueChanged<ReminderSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay(hour: settings.hour, minute: settings.minute);
    return AccountRow(
      badge: const AccountIconBadge(icon: AppIcons.scheduleOutlined),
      title: context.tr.reminders.settings.time,
      trailing: Text(
        MaterialLocalizations.of(context).formatTimeOfDay(time),
        style: Theme.of(context).textTheme.titleSmall,
      ),
      onTap: () => _pick(context, time),
      showDivider: true,
    );
  }

  Future<void> _pick(BuildContext context, TimeOfDay current) async {
    final picked = await showTimePicker(context: context, initialTime: current);
    if (picked == null) return;
    onChanged(settings.copyWith(hour: picked.hour, minute: picked.minute));
  }
}

/// One kind of reminder with its switch and, where the day is up to the
/// breeder, a stepper for it.
class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.icon,
    required this.title,
    required this.hint,
    required this.enabled,
    required this.onEnabled,
    this.day,
    this.onDay,
    this.isLast = false,
  });

  final IconData icon;
  final String title;
  final String hint;
  final bool enabled;
  final ValueChanged<bool> onEnabled;
  final int? day;
  final ValueChanged<int>? onDay;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final day = this.day;
    final onDay = this.onDay;
    return AccountRow(
      badge: AccountIconBadge(icon: icon),
      title: title,
      subtitle: Text(hint),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (enabled && day != null && onDay != null)
            _DayStepper(day: day, onChanged: onDay),
          Switch(value: enabled, onChanged: onEnabled),
        ],
      ),
      showDivider: !isLast,
    );
  }
}

/// Minus and plus buttons that move a day offset within
/// [ReminderSettings.dayRange].
class _DayStepper extends StatelessWidget {
  const _DayStepper({required this.day, required this.onChanged});

  final int day;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.reminders.settings;
    const range = ReminderSettings.dayRange;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: const Icon(AppIcons.removeIcon, size: 18),
          tooltip: tr.earlier,
          onPressed: day > range.min ? () => onChanged(day - 1) : null,
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: const Icon(AppIcons.add, size: 18),
          tooltip: tr.later,
          onPressed: day < range.max ? () => onChanged(day + 1) : null,
        ),
      ],
    );
  }
}
