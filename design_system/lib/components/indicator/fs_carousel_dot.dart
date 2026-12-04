import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';

/// Figma: carouselDot (2165:8349) — 2027 Friends Screen Library / Indicator
///
/// 캐러셀 점 하나 (6 × 6).
///
///   디자인 변수 : state(activeWhite|defaultDim|activeGreen|defaultNor|defaultMore)
///   개발 추가   : (없음)
///
/// 색 (라이브러리 Spec):
///   activeWhite — contents/white          defaultDim  — contents/white 30%
///   activeGreen — contents/brand          defaultNor  — contents/dimed
///   defaultMore — contents/dimed, 지름 4 (6 칸 가운데)
enum FsCarouselDotState {
  activeWhite,
  defaultDim,
  activeGreen,
  defaultNor,
  defaultMore,
}

class FsCarouselDot extends StatelessWidget {
  const FsCarouselDot({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.state = FsCarouselDotState.activeWhite,
  });

  final FsCarouselDotState state;

  /// 점 칸 크기 — 라이브러리 스펙 크기 6 × 6 (숫자 허용)
  static const size = 6.0;

  /// 토큰 대기: 시안 DefaultMore 점 지름 4 (Size 토큰 없음)
  static const _moreSize = 4.0;

  /// 토큰 대기: 시안 DefaultDim 흰색 30% (Opacity 토큰 없음) → contents/white + 투명도 0.3 임시
  static const _dimOpacity = 0.3;

  /// 토큰 대기: 시안 contents/brand #22BB5F → FsColors.actionPrimary (#22BB5F) 임시
  static const _brand = FsColors.actionPrimary;

  /// 토큰 대기: 시안 contents/dimed #D0D7DC → FsColors.borderSecondary (#D0D7DC, 의미는 테두리) 임시
  static const _dimed = FsColors.borderSecondary;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      FsCarouselDotState.activeWhite => FsColors.contentsWhite,
      FsCarouselDotState.defaultDim => FsColors.contentsWhite.withValues(
        alpha: _dimOpacity,
      ),
      FsCarouselDotState.activeGreen => _brand,
      FsCarouselDotState.defaultNor => _dimed,
      FsCarouselDotState.defaultMore => _dimed,
    };
    final dot = state == FsCarouselDotState.defaultMore ? _moreSize : size;

    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Container(
          width: dot,
          height: dot,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}
