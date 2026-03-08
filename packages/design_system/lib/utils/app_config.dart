import 'package:package_info_plus/package_info_plus.dart';

class DSAppConfig {
  DSAppConfig._();

  static String _appName = 'default';

  static String get appName => _appName;

  static Future<void> init() async {
    try {
      final info = await PackageInfo.fromPlatform();
      _appName = info.appName;
    } catch (_) {
      _appName = 'default';
    }
  }
}
