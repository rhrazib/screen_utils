
import 'screen_utils_platform_interface.dart';

class ScreenUtils {
  Future<String?> getPlatformVersion() {
    return ScreenUtilsPlatform.instance.getPlatformVersion();
  }
}
