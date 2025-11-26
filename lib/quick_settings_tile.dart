
import 'quick_settings_tile_platform_interface.dart';

class QuickSettingsTile {
  Future<String?> getPlatformVersion() {
    return QuickSettingsTilePlatform.instance.getPlatformVersion();
  }
}
