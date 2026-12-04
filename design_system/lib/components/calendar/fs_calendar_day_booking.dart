import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';
import 'fs_calendar_number.dart';

/// Figma: calendarDayBooking (2200:10754) — 2027 Friends Screen Library / Calendar
///
/// 요일 + 날짜 한 칸 (42 × 78). 통합 예약 주간 달력용.
///
///   디자인 변수 : state(default_|selected|disabled|today) · weekend
///   개발 추가   : number (안쪽 calendarNumber 글자, 콘솔에 노출 안 됨) · onTap
///
/// 요일 reg/h8 contents/tertiary → gap/contents/3xl(16) → calendarNumber.
/// 라이브러리에 hasRest 가 노출되지 않아 휴무 점은 두지 않는다.
class FsCalendarDayBooking extends StatelessWidget {
  const FsCalendarDayBooking({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.state = FsCalendarNumberState.default_,
    this.weekend = '월',
    // ── 개발 추가 ──
    this.number = '4',
    this.onTap,
  });

  final FsCalendarNumberState state;

  /// 디자인 콘솔 `weekend` — 요일 글자
  final String weekend;

  /// 개발 추가 — 날짜 숫자
  final String number;

  /// 개발 추가 — 날짜 누름. disabled 면 무시한다.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: FsCalendarNumber.size,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            weekend,
            textAlign: TextAlign.center,
            style: FsTypography.regularH8.copyWith(
              color: FsColors.contentsTertiary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContents3xl),
          FsCalendarNumber(state: state, number: number, onTap: onTap),
        ],
      ),
    );
  }
}
