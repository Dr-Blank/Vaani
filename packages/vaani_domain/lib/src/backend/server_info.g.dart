// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerInfo _$ServerInfoFromJson(Map<String, dynamic> json) => _ServerInfo(
  backendKind: $enumDecode(_$BackendKindEnumMap, json['backendKind']),
  url: Uri.parse(json['url'] as String),
  version: json['version'] as String,
  name: json['name'] as String?,
  authMethods:
      (json['authMethods'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$AuthMethodEnumMap, e))
          .toSet() ??
      const {},
  oidcButtonText: json['oidcButtonText'] as String?,
  capabilities:
      (json['capabilities'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$CapabilityEnumMap, e))
          .toSet() ??
      const {},
);

Map<String, dynamic> _$ServerInfoToJson(_ServerInfo instance) =>
    <String, dynamic>{
      'backendKind': _$BackendKindEnumMap[instance.backendKind]!,
      'url': instance.url.toString(),
      'version': instance.version,
      'name': instance.name,
      'authMethods': instance.authMethods
          .map((e) => _$AuthMethodEnumMap[e]!)
          .toList(),
      'oidcButtonText': instance.oidcButtonText,
      'capabilities': instance.capabilities
          .map((e) => _$CapabilityEnumMap[e]!)
          .toList(),
    };

const _$BackendKindEnumMap = {
  BackendKind.audiobookshelf: 'audiobookshelf',
  BackendKind.memory: 'memory',
};

const _$AuthMethodEnumMap = {
  AuthMethod.password: 'password',
  AuthMethod.oidc: 'oidc',
  AuthMethod.apiKey: 'apiKey',
};

const _$CapabilityEnumMap = {
  Capability.apiKeyLogin: 'apiKeyLogin',
  Capability.refreshTokens: 'refreshTokens',
  Capability.collapseSeries: 'collapseSeries',
  Capability.batchProgressUpdate: 'batchProgressUpdate',
  Capability.offlineSessionSync: 'offlineSessionSync',
  Capability.hideFromContinueListening: 'hideFromContinueListening',
  Capability.ebookProgress: 'ebookProgress',
};
