import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'quick_settings_tile_platform_interface.dart';

/// An implementation of [QuickSettingsTilePlatform] that uses method channels.
class MethodChannelQuickSettingsTile extends QuickSettingsTilePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('quick_settings_tile');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
