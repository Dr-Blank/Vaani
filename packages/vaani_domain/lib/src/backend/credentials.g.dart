// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credentials.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenCredentials _$TokenCredentialsFromJson(Map<String, dynamic> json) =>
    TokenCredentials(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$TokenCredentialsToJson(TokenCredentials instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'runtimeType': instance.$type,
    };

ApiKeyCredentials _$ApiKeyCredentialsFromJson(Map<String, dynamic> json) =>
    ApiKeyCredentials(
      json['key'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$ApiKeyCredentialsToJson(ApiKeyCredentials instance) =>
    <String, dynamic>{'key': instance.key, 'runtimeType': instance.$type};

LegacyTokenCredentials _$LegacyTokenCredentialsFromJson(
  Map<String, dynamic> json,
) => LegacyTokenCredentials(
  json['token'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$LegacyTokenCredentialsToJson(
  LegacyTokenCredentials instance,
) => <String, dynamic>{'token': instance.token, 'runtimeType': instance.$type};
