import 'package:flutter_test/flutter_test.dart';
import 'package:quick_settings_tile/quick_settings_tile.dart';
import 'package:quick_settings_tile/quick_settings_tile_platform_interface.dart';
import 'package:quick_settings_tile/quick_settings_tile_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockQuickSettingsTilePlatform
    with MockPlatformInterfaceMixin
    implements QuickSettingsTilePlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final QuickSettingsTilePlatform initialPlatform =
      QuickSettingsTilePlatform.instance;

  test('$MethodChannelQuickSettingsTile is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelQuickSettingsTile>());
  });

  test('getPlatformVersion', () async {
    QuickSettingsTile quickSettingsTilePlugin = QuickSettingsTile();
    MockQuickSettingsTilePlatform fakePlatform =
        MockQuickSettingsTilePlatform();
    QuickSettingsTilePlatform.instance = fakePlatform;

    expect(await quickSettingsTilePlugin.getPlatformVersion(), '42');
  });
}
