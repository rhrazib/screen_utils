import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'screen_utils_method_channel.dart';

abstract class ScreenUtilsPlatform extends PlatformInterface {
  /// Constructs a ScreenUtilsPlatform.
  ScreenUtilsPlatform() : super(token: _token);

  static final Object _token = Object();

  static ScreenUtilsPlatform _instance = MethodChannelScreenUtils();

  /// The default instance of [ScreenUtilsPlatform] to use.
  ///
  /// Defaults to [MethodChannelScreenUtils].
  static ScreenUtilsPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ScreenUtilsPlatform] when
  /// they register themselves.
  static set instance(ScreenUtilsPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
