import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:vaani/settings/metadata/metadata_provider.dart';
import 'package:vaani_domain/vaani_domain.dart';

part 'playback_client.g.dart';

/// Formats every Vaani player decodes (ExoPlayer on Android, mpv on
/// desktop). The server transcodes tracks in any other format.
const supportedMimeTypes = [
  'audio/flac',
  'audio/mpeg',
  'audio/mp4',
  'audio/ogg',
  'audio/aac',
  'audio/webm',
];

/// This device as the server sees it when a session starts.
@Riverpod(keepAlive: true)
Future<PlaybackClient> playbackClient(Ref ref) async {
  final info = await PackageInfo.fromPlatform();
  final support = await getApplicationSupportDirectory();
  return PlaybackClient(
    clientName: info.appName,
    clientVersion: info.version,
    deviceId: await installId(File(p.join(support.path, 'device_id'))),
    deviceName: await ref.watch(deviceNameProvider.future),
    manufacturer: await ref.watch(deviceManufacturerProvider.future),
    model: await ref.watch(deviceModelProvider.future),
    sdkVersion: await ref.watch(deviceSdkVersionProvider.future),
    supportedMimeTypes: supportedMimeTypes,
  );
}

/// An id made once per install and kept in [file], so the server counts
/// sessions from this device as one device.
Future<String> installId(File file) async {
  if (await file.exists()) {
    final id = (await file.readAsString()).trim();
    if (id.isNotEmpty) return id;
  }
  final id = const Uuid().v4();
  await file.parent.create(recursive: true);
  await file.writeAsString(id);
  return id;
}
