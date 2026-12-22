import 'dart:io';

import 'package:flutter/services.dart';

const _channel = MethodChannel('vaani/storage');

/// Bytes free on the volume holding [path]; null where the platform can't
/// tell (only Android can now). Errors pass to the caller, which logs them.
Future<int?> freeBytes(String path) async {
  if (!Platform.isAndroid) return null;
  return _channel.invokeMethod<int>('freeBytes', {'path': path});
}

/// A download that won't fit on the device.
class NotEnoughSpace implements Exception {
  const NotEnoughSpace({required this.needed, required this.free});

  final int needed;
  final int free;

  @override
  String toString() => 'NotEnoughSpace(needed: $needed, free: $free)';
}
