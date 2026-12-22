import 'dart:io';

import 'package:flutter/services.dart';

const _channel = MethodChannel('vaani/storage');

/// Bytes free on the volume holding [path]; null where the platform can't
/// tell (only Android can now).
Future<int?> freeBytes(String path) async {
  if (!Platform.isAndroid) return null;
  try {
    return await _channel.invokeMethod<int>('freeBytes', {'path': path});
  } on PlatformException {
    return null;
  }
}

/// A download that won't fit on the device.
class NotEnoughSpace implements Exception {
  const NotEnoughSpace({required this.needed, required this.free});

  final int needed;
  final int free;

  @override
  String toString() => 'NotEnoughSpace(needed: $needed, free: $free)';
}
