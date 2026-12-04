import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';

/// Figma: calendarNumber (2200:10733) — 2027 Friends Screen Library / Calendar
///
/// 달력 날짜 한 칸 (42 × 42 원).
///
///   디자인 변수 : state(default_|selected|disabled|today) · number · hasRest
///   개발 추가   : dot1 · dot2 (Rest 레이어 안 점 이름 그대로) · onTap
///
/// 색 (라이브러리 Spec):
///   default_ — 글자 contents/secondary
///   selected — 원 contents/brand + 글자 contents/white
///   disabled — 글자 contents/tertiary (누를 수 없음)
///   today    — 글자 contents/brand
/// Rest — 42 × 6, top 35. dot1(매장 휴업일) cx 18 · dot2(프로 휴무일) cx 24.
/// 점 하나만 켜도 자리는 라이브러리 좌표 그대로 둔다 (가운데로 옮기지 않음).
enum FsCalendarNumberState { default_, selected, disabled, today }

class FsCalendarNumber extends StatelessWidget {
  const FsCalendarNumber({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.state = FsCalendarNumberState.default_,
    this.number = '4',
    this.hasRest = false,
    // ── 개발 추가 ──
    this.dot1 = true,
    this.dot2 = true,
    this.onTap,
  });

  final FsCalendarNumberState state;
  final String number;

  /// 디자인 콘솔 `hasRest` — 휴무 점 표시
  final bool hasRest;

  /// 개발 추가 — Rest/dot1 (매장 휴업일, functional/s1)
  final bool dot1;

  /// 개발 추가 — Rest/dot2 (프로 휴무일, functional/s4)
  final bool dot2;

  /// 개발 추가 — 날짜 누름. disabled 면 무시한다.
  final VoidCallback? onTap;

  /// 셀 크기 — 라이브러리 스펙 크기 42 × 42 (숫자 허용)
  static const size = 42.0;

  /// 휴무 점 지름 — 토큰 대기: 시안 Rest 점 6 (Size 토큰 없음)
  static const _dotSize = 6.0;

  /// 휴무 점 위치 — 토큰 대기: 시안 Rest top 35 (Size 토큰 없음)
  static const _restTop = 35.0;

  /// 토큰 대기: 시안 contents/brand #22BB5F → FsColors.actionPrimary (#22BB5F) 임시
  static const _brand = FsColors.actionPrimary;

  /// 토큰 대기: 시안 functional/s1 #FF9D88 → FsColors.scoreEagle (#FF9D88) 임시
  /// — 의미가 다른 토큰(스코어 이글)이다. 휴무 점 의미 토큰이 생기면 바꾼다.
  static const dot1Color = FsColors.scoreEagle;

  /// 토큰 대기: 시안 functional/s4 #8CD6FF → FsColors.scoreDown (#8CD6FF) 임시
  /// — 의미가 다른 토큰(매치 다운)이다. 휴무 점 의미 토큰이 생기면 바꾼다.
  static const dot2Color = FsColors.scoreDown;

  bool get _disabled => state == FsCalendarNumberState.disabled;

  @override
  Widget build(BuildContext context) {
    final textColor = switch (state) {
      FsCalendarNumberState.default_ => FsColors.contentsSecondary,
      FsCalendarNumberState.selected => FsColors.contentsWhite,
      FsCalendarNumberState.disabled => FsColors.contentsTertiary,
      FsCalendarNumberState.today => _brand,
    };

    return GestureDetector(
      onTap: _disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: state == FsCalendarNumberState.selected ? _brand : null,
          borderRadius: BorderRadius.circular(FsRadius.full),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              number,
              textAlign: TextAlign.center,
              style: FsTypography.boldH4.copyWith(color: textColor),
            ),
            if (hasRest) ...[
              // dot1 왼쪽 끝 = 가운데 - 점 지름 (cx 18), dot2 왼쪽 끝 = 가운데 (cx 24)
              if (dot1)
                Positioned(
                  left: size / 2 - _dotSize,
                  top: _restTop,
                  child: _dot(dot1Color),
                ),
              if (dot2)
                Positioned(
                  left: size / 2,
                  top: _restTop,
                  child: _dot(dot2Color),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _dot(Color color) => Container(
    width: _dotSize,
    height: _dotSize,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
