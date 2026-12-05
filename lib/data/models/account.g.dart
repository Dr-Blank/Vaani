// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Account _$AccountFromJson(Map<String, dynamic> json) => _Account(
  id: AccountId.fromJson(json['id'] as String),
  kind: $enumDecode(_$BackendKindEnumMap, json['kind']),
  serverUrl: Uri.parse(json['serverUrl'] as String),
  userId: json['userId'] as String,
  username: json['username'] as String,
  activeLibraryId: json['activeLibraryId'] == null
      ? null
      : LibraryId.fromJson(json['activeLibraryId'] as String),
  signInGeneration: (json['signInGeneration'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AccountToJson(_Account instance) => <String, dynamic>{
  'id': instance.id.toJson(),
  'kind': _$BackendKindEnumMap[instance.kind]!,
  'serverUrl': instance.serverUrl.toString(),
  'userId': instance.userId,
  'username': instance.username,
  'activeLibraryId': instance.activeLibraryId?.toJson(),
  'signInGeneration': instance.signInGeneration,
};

const _$BackendKindEnumMap = {
  BackendKind.audiobookshelf: 'audiobookshelf',
  BackendKind.memory: 'memory',
};

_AccountsBackup _$AccountsBackupFromJson(Map<String, dynamic> json) =>
    _AccountsBackup(
      accounts:
          (json['accounts'] as List<dynamic>?)
              ?.map((e) => AccountBackup.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      activeAccountId: json['activeAccountId'] == null
          ? null
          : AccountId.fromJson(json['activeAccountId'] as String),
    );

Map<String, dynamic> _$AccountsBackupToJson(_AccountsBackup instance) =>
    <String, dynamic>{
      'accounts': instance.accounts,
      'activeAccountId': instance.activeAccountId?.toJson(),
    };

_AccountBackup _$AccountBackupFromJson(Map<String, dynamic> json) =>
    _AccountBackup(
      account: Account.fromJson(json['account'] as Map<String, dynamic>),
      credentials: json['credentials'] == null
          ? null
          : Credentials.fromJson(json['credentials'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountBackupToJson(_AccountBackup instance) =>
    <String, dynamic>{
      'account': instance.account,
      'credentials': instance.credentials,
    };
