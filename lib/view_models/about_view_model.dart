import 'package:flutter/foundation.dart';

import '../data/services/app_info_service.dart';

class AboutViewModel extends ChangeNotifier {
  AboutViewModel(this._service);

  final AppInfoService _service;

  // ── ① 화면에 보일 버전 문구 (초기값: 읽는 중) ──
  String _versionLabel = '확인 중...';
  bool _disposed = false;

  String get versionLabel => _versionLabel;

  // ── ② 버전 읽기: 실패해도 화면 전체는 정상, 문구만 변경 ──
  Future<void> load() async {
    try {
      _versionLabel = await _service.getVersionLabel();
    } catch (_) {
      _versionLabel = '확인할 수 없음';
    }
    // ── ③ 읽는 도중 화면을 나갔으면 알리지 않음 ──
    if (_disposed) return;
    notifyListeners();
  }

  // ── ④ dispose 표시 ──
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
