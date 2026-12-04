// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../get_notification_settings_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetNotificationSettingsResponseDefault
_$GetNotificationSettingsResponseDefaultFromJson(Map<String, dynamic> json) =>
    _GetNotificationSettingsResponseDefault(
      data: NotificationData.fromJson(json['data'] as Map<String, dynamic>),
      settings: NotificationSettings.fromJson(
        json['settings'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$GetNotificationSettingsResponseDefaultToJson(
  _GetNotificationSettingsResponseDefault instance,
) => <String, dynamic>{
  'data': instance.data.toJson(),
  'settings': instance.settings.toJson(),
};

_NotificationDataDefault _$NotificationDataDefaultFromJson(
  Map<String, dynamic> json,
) => _NotificationDataDefault(
  events: (json['events'] as List<dynamic>)
      .map((e) => NotificationEvent.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NotificationDataDefaultToJson(
  _NotificationDataDefault instance,
) => <String, dynamic>{
  'events': instance.events.map((e) => e.toJson()).toList(),
};
