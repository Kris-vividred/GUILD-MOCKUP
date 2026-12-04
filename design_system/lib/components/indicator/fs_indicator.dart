import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';
import 'fs_carousel_dot.dart';

/// Figma: carouselGroup (2165:8417) — 2027 Friends Screen Library / Indicator
///
/// 캐러셀 페이지 점 묶음. 점 6 · 간격 gap/contents/md(6).
///
///   디자인 변수 : dot(dot01|dot02|dot03|dot04|dot05)
///   개발 추가   : count · index · white
///
/// 그리는 법
///   count ≤ 5 — 점을 모두 그린다 (More 없음). 현재 점 Active, 나머지 Default.
///   count > 5 — carouselGroup 5칸 창 (54 × 6). 현재 점이 가운데,
///               바로 옆 Nor · 그 옆 More, 페이지가 없는 칸은 빈칸.
///               dot 은 처음(01) · 둘째(02) · 중간(03) · 끝에서 둘째(04) · 끝(05).
///   white     — 어두운 배경(광고 배너) 위. ActiveWhite · DefaultDim 으로 그린다.
///
/// 사용 규칙: 2페이지 이상일 때만 · 눌러서 이동하지 않음 (onTap 없음) ·
/// 배경에 따라 ActiveGreen · ActiveWhite.
enum FsIndicatorDot { dot01, dot02, dot03, dot04, dot05 }

class FsIndicator extends StatelessWidget {
  const FsIndicator({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.dot,
    // ── 개발 추가 ──
    required this.count,
    this.index = 0,
    this.white = false,
  }) : assert(count >= 2, '인디케이터는 2페이지 이상일 때만'),
       assert(index >= 0 && index < count, 'index 는 0 … count-1'),
       assert(!(white && count > 5), '흰색 More 점은 라이브러리에 없음 — 흰색은 5페이지 이하만');

  /// 디자인 콘솔 `dot` — count > 5 일 때 창 위치. null 이면 count · index 로 계산.
  final FsIndicatorDot? dot;

  /// 개발 추가 — 페이지 수
  final int count;

  /// 개발 추가 — 현재 페이지 (0부터)
  final int index;

  /// 개발 추가 — 어두운 배경 위 흰 점 (ActiveWhite · DefaultDim)
  final bool white;

  /// carouselGroup 칸 수 — 라이브러리 스펙 (최대 5)
  static const _window = 5;

  FsIndicatorDot get _dot {
    if (dot != null) return dot!;
    if (index == 0) return FsIndicatorDot.dot01;
    if (index == 1) return FsIndicatorDot.dot02;
    if (index == count - 1) return FsIndicatorDot.dot05;
    if (index == count - 2) return FsIndicatorDot.dot04;
    return FsIndicatorDot.dot03;
  }

  @override
  Widget build(BuildContext context) {
    final active = white
        ? FsCarouselDotState.activeWhite
        : FsCarouselDotState.activeGreen;
    final normal = white
        ? FsCarouselDotState.defaultDim
        : FsCarouselDotState.defaultNor;

    final List<Widget> dots;
    if (count <= _window) {
      dots = [
        for (var i = 0; i < count; i++)
          FsCarouselDot(state: i == index ? active : normal),
      ];
    } else {
      // 가운데 칸(0)이 현재 점. dot01 은 왼쪽 두 칸이 비고, dot05 는 오른쪽 두 칸이 빈다.
      final (emptyLeft, emptyRight) = switch (_dot) {
        FsIndicatorDot.dot01 => (2, 0),
        FsIndicatorDot.dot02 => (1, 0),
        FsIndicatorDot.dot03 => (0, 0),
        FsIndicatorDot.dot04 => (0, 1),
        FsIndicatorDot.dot05 => (0, 2),
      };
      dots = [
        for (var k = -2; k <= 2; k++)
          // 빈칸은 바깥 칸(±2)부터 채운다
          if ((k < 0 && k + 2 < emptyLeft) || (k > 0 && 2 - k < emptyRight))
            const SizedBox(width: FsCarouselDot.size)
          else
            FsCarouselDot(
              state: k == 0
                  ? active
                  : (k.abs() == 1 ? normal : FsCarouselDotState.defaultMore),
            ),
      ];
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < dots.length; i++) ...[
          if (i > 0) const SizedBox(width: FsSpacing.gapContentsMd),
          dots[i],
        ],
      ],
    );
  }
}
