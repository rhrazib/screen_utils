import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'screen_utils_platform_interface.dart';

/// An implementation of [ScreenUtilsPlatform] that uses method channels.
class MethodChannelScreenUtils extends ScreenUtilsPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('screen_utils');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
