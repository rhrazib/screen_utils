import 'package:flutter_test/flutter_test.dart';
import 'package:screen_utils/screen_utils.dart';
import 'package:screen_utils/screen_utils_platform_interface.dart';
import 'package:screen_utils/screen_utils_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockScreenUtilsPlatform
    with MockPlatformInterfaceMixin
    implements ScreenUtilsPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final ScreenUtilsPlatform initialPlatform = ScreenUtilsPlatform.instance;

  test('$MethodChannelScreenUtils is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelScreenUtils>());
  });

  test('getPlatformVersion', () async {
    ScreenUtils screenUtilsPlugin = ScreenUtils();
    MockScreenUtilsPlatform fakePlatform = MockScreenUtilsPlatform();
    ScreenUtilsPlatform.instance = fakePlatform;

    expect(await screenUtilsPlugin.getPlatformVersion(), '42');
  });
}
