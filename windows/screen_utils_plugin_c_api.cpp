#include "include/screen_utils/screen_utils_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "screen_utils_plugin.h"

void ScreenUtilsPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  screen_utils::ScreenUtilsPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
