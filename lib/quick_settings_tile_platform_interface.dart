import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'quick_settings_tile_method_channel.dart';

abstract class QuickSettingsTilePlatform extends PlatformInterface {
  /// Constructs a QuickSettingsTilePlatform.
  QuickSettingsTilePlatform() : super(token: _token);

  static final Object _token = Object();

  static QuickSettingsTilePlatform _instance = MethodChannelQuickSettingsTile();

  /// The default instance of [QuickSettingsTilePlatform] to use.
  ///
  /// Defaults to [MethodChannelQuickSettingsTile].
  static QuickSettingsTilePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [QuickSettingsTilePlatform] when
  /// they register themselves.
  static set instance(QuickSettingsTilePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
