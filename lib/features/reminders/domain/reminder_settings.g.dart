// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReminderSettings _$ReminderSettingsFromJson(Map<String, dynamic> json) =>
    _ReminderSettings(
      enabled: json['enabled'] as bool? ?? false,
      hour: (json['hour'] as num?)?.toInt() ?? 8,
      minute: (json['minute'] as num?)?.toInt() ?? 0,
      candling: json['candling'] as bool? ?? true,
      candlingDay: (json['candlingDay'] as num?)?.toInt() ?? 7,
      hatch: json['hatch'] as bool? ?? true,
      ringing: json['ringing'] as bool? ?? true,
      ringingDay: (json['ringingDay'] as num?)?.toInt() ?? 6,
      fledge: json['fledge'] as bool? ?? true,
    );

Map<String, dynamic> _$ReminderSettingsToJson(_ReminderSettings instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'hour': instance.hour,
      'minute': instance.minute,
      'candling': instance.candling,
      'candlingDay': instance.candlingDay,
      'hatch': instance.hatch,
      'ringing': instance.ringing,
      'ringingDay': instance.ringingDay,
      'fledge': instance.fledge,
    };
