import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../view_models/about_view_model.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // ── ① 이 화면의 전체 경로 (마이페이지에서 push할 때 사용) ──
  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    // ── ② 1주차 Theme의 글자 스타일 + ViewModel의 버전 문구 구독 ──
    final textTheme = Theme.of(context).textTheme;
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      // ── ③ 자식 화면 AppBar: 가운데 제목 + 자동 뒤로가기 ──
      appBar: AppBar(
        title: const Text('앱 정보'),
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 47, 24, 24),
        children: [
          // ── ④ 앱 로고·이름·버전 ──
          Center(
            child: Image.asset('assets/logos/movielog_logo.png', width: 84),
          ),
          const SizedBox(height: 32),
          Text(
            'MovieLog',
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.labelText,
            ),
          ),
          const SizedBox(height: 11),
          Text(
            '버전 $versionLabel',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.commentText),
          ),
          const SizedBox(height: 36),

          // ── ⑤ TMDB 출처 카드 ──
          Container(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
            decoration: BoxDecoration(
              color: AppColors.cardFill,
              border: Border.all(color: AppColors.cardBorder),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '영화 정보 · TMDB',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                // TMDB 공식 로고는 SVG로 배포되므로 SvgPicture로 그린다 (색·비율 변경 금지)
                SvgPicture.asset('assets/logos/tmdb_logo.svg', width: 120),
                const SizedBox(height: 25),
                Text(
                  'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.commentText,
                  ),
                ),
                const SizedBox(height: 10),
                SelectableText(
                  'https://www.themoviedb.org',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 35),

          // ── ⑥ 오픈소스 라이선스 ──
          Text(
            '오픈소스 라이선스',
            style: textTheme.titleMedium?.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.labelText,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Manrope · Material Symbols',
            style: textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              color: AppColors.commentText,
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              // ── ⑦ Flutter SDK·패키지 라이선스 페이지 열기 ──
              onPressed: () => showLicensePage(
                context: context,
                applicationName: 'MovieLog',
              ),
              child: const Text('Flutter/패키지 라이선스 보기'),
            ),
          ),
        ],
      ),
    );
  }
}
