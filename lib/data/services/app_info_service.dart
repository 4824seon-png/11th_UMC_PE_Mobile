import 'package:package_info_plus/package_info_plus.dart';

// ── ① 설치된 앱의 버전 정보를 읽는 Service ──
class AppInfoService {
  Future<String> getVersionLabel() async {
    // ── ② 플랫폼(Android/iOS)에서 패키지 정보 읽기 ──
    final info = await PackageInfo.fromPlatform();
    // ── ③ "1.0.0 (1)" 형태로 조립 ──
    return '${info.version} (${info.buildNumber})';
  }
}
