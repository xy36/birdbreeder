import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.income,
    required this.expense,
    required this.sexMale,
    required this.sexFemale,
    required this.sexUnknown,
    required this.statusSuccess,
    required this.statusWarning,
    required this.statusError,
    required this.statusInfo,
  });

  final Color income;
  final Color expense;
  final Color sexMale;
  final Color sexFemale;
  final Color sexUnknown;
  final Color statusSuccess;
  final Color statusWarning;
  final Color statusError;
  final Color statusInfo;

  static const AppColors light = AppColors(
    income: Color(0xff2e6b3f),
    expense: Color(0xffa33d24),
    sexMale: Color(0xff3b6a9e),
    sexFemale: Color(0xffa3385e),
    sexUnknown: Color(0xff5c6a61),
    statusSuccess: Color(0xff3f6b4e),
    statusWarning: Color(0xff875a0c),
    statusError: Color(0xffa8261e),
    statusInfo: Color(0xff3d6680),
  );

  static const AppColors dark = AppColors(
    income: Color(0xff8cc49a),
    expense: Color(0xfff0a48f),
    sexMale: Color(0xff9db9f0),
    sexFemale: Color(0xfff0a3c0),
    sexUnknown: Color(0xff9aa39c),
    statusSuccess: Color(0xffa5d0b1),
    statusWarning: Color(0xffe7c27a),
    statusError: Color(0xfff2b8b5),
    statusInfo: Color(0xff9cc3db),
  );

  /// Delete actions in menus, which are built without a [BuildContext].
  ///
  /// A mid red that keeps at least 3:1 against both the light and the dark
  /// sheet background, the minimum for icons.
  static const Color destructive = Color(0xffc0392b);

  @override
  AppColors copyWith({
    Color? income,
    Color? expense,
    Color? sexMale,
    Color? sexFemale,
    Color? sexUnknown,
    Color? statusSuccess,
    Color? statusWarning,
    Color? statusError,
    Color? statusInfo,
  }) {
    return AppColors(
      income: income ?? this.income,
      expense: expense ?? this.expense,
      sexMale: sexMale ?? this.sexMale,
      sexFemale: sexFemale ?? this.sexFemale,
      sexUnknown: sexUnknown ?? this.sexUnknown,
      statusSuccess: statusSuccess ?? this.statusSuccess,
      statusWarning: statusWarning ?? this.statusWarning,
      statusError: statusError ?? this.statusError,
      statusInfo: statusInfo ?? this.statusInfo,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      sexMale: Color.lerp(sexMale, other.sexMale, t)!,
      sexFemale: Color.lerp(sexFemale, other.sexFemale, t)!,
      sexUnknown: Color.lerp(sexUnknown, other.sexUnknown, t)!,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusError: Color.lerp(statusError, other.statusError, t)!,
      statusInfo: Color.lerp(statusInfo, other.statusInfo, t)!,
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get appColors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;
}
