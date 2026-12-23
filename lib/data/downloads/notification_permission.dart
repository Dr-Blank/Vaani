import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/services.dart';
import 'package:vaani/data/downloads/downloader.dart';

const _channel = MethodChannel('vaani/notifications');

/// Whether the system lets the app show notifications. Granted where that
/// needs no asking: desktop, and Android before 13.
class NotificationPermission {
  const NotificationPermission();

  static const _type = PermissionType.notifications;

  Future<bool> isGranted() async =>
      !Platform.isAndroid ||
      await downloader.permissions.status(_type) == PermissionStatus.granted;

  /// Shows the system's dialog; whether it is granted after. Android shows
  /// none once the user has refused twice.
  Future<bool> request() async {
    if (await isGranted()) return true;
    await downloader.permissions.request(_type);
    return isGranted();
  }

  /// Like [request], but opens the system's settings for the app when no
  /// dialog can be shown any more.
  Future<bool> requestOrOpenSettings() async {
    final permissions = downloader.permissions;
    final before = await permissions.shouldShowRationale(_type);
    if (await request()) return true;
    // Both false only when never refused or refused for good, and the
    // request just rules out the first.
    if (!before && !await permissions.shouldShowRationale(_type)) {
      await _channel.invokeMethod<void>('openSettings');
    }
    return false;
  }
}
