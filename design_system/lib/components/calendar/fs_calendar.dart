import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';
import '../picker/fs_picker_month.dart';
import 'fs_calendar_number.dart';

/// Figma: Calendar, Month/Booking (2200:10775) — 2027 Friends Screen Library / Calendar
///
/// 월 달력 (예약용). pickerMonth 헤더 + 요일 + 날짜 그리드(calendarNumber).
/// 라이브러리에서 이 그리드는 컴포넌트 세트가 아니라 예시 프레임이라 속성이 모두 개발 추가다.
///
///   디자인 변수 : (없음 — 셀은 FsCalendarNumber, 헤더는 FsPickerMonth)
///   개발 추가   : month · selectedDate · today · firstDate · lastDate ·
///                disabledDays · dot1Days · dot2Days · weekLabels ·
///                onSelect · onPrevTap · onNextTap
///
/// 레이아웃 (Spec): 셀 42 · 가로 간격 gap/contents/sm(4) · 세로 간격 gap/contents/3xl(16),
/// 요일 ↔ 날짜 16, 헤더 ↔ 요일 20. 일요일 시작.
/// 상태 우선순위: disabled(범위 밖 · disabledDays) > selected > today > default_.
/// 사용 규칙: 월 이동은 화살표(pickerMonth)와 항상 함께 — 헤더를 빼는 옵션은 두지 않는다.
class FsCalendar extends StatelessWidget {
  FsCalendar({
    super.key,
    // ── 개발 추가 ──
    required this.month,
    this.selectedDate,
    this.today,
    this.firstDate,
    this.lastDate,
    this.disabledDays = const {},
    this.dot1Days = const {},
    this.dot2Days = const {},
    this.weekLabels = const ['일', '월', '화', '수', '목', '금', '토'],
    this.onSelect,
    this.onPrevTap,
    this.onNextTap,
  }) : assert(weekLabels.length == 7, '요일 글자는 7개'),
       assert(
         selectedDate == null ||
             !_isDisabledDay(selectedDate, firstDate, lastDate, disabledDays),
         '선택한 날짜가 비활성 날짜일 수 없음 (범위 밖 날짜는 Disable)',
       );

  /// 개발 추가 — 보여 줄 달 (일자는 무시)
  final DateTime month;

  /// 개발 추가 — 선택한 날 (selected)
  final DateTime? selectedDate;

  /// 개발 추가 — 오늘 (today). null 이면 표시하지 않는다.
  final DateTime? today;

  /// 개발 추가 — 고를 수 있는 첫날 · 마지막날. 범위 밖은 disabled.
  final DateTime? firstDate;
  final DateTime? lastDate;

  /// 개발 추가 — 범위 안이지만 고를 수 없는 날 (예: 매장 휴업일)
  final Set<DateTime> disabledDays;

  /// 개발 추가 — 휴무 점 dot1 (매장 휴업일) 을 찍을 날
  final Set<DateTime> dot1Days;

  /// 개발 추가 — 휴무 점 dot2 (프로 휴무일) 을 찍을 날
  final Set<DateTime> dot2Days;

  /// 개발 추가 — 요일 머리글 (일요일부터 7개)
  final List<String> weekLabels;

  /// 개발 추가 — 날짜 누름 (disabled 날짜는 부르지 않음)
  final ValueChanged<DateTime>? onSelect;

  /// 개발 추가 — 이전 · 다음 달. null 이면 그 화살표는 연하게 · 누를 수 없음.
  final VoidCallback? onPrevTap;
  final VoidCallback? onNextTap;

  static bool _contains(Set<DateTime> days, DateTime d) =>
      days.any((e) => DateUtils.isSameDay(e, d));

  static bool _isDisabledDay(
    DateTime d,
    DateTime? first,
    DateTime? last,
    Set<DateTime> disabled,
  ) {
    final day = DateUtils.dateOnly(d);
    if (first != null && day.isBefore(DateUtils.dateOnly(first))) return true;
    if (last != null && day.isAfter(DateUtils.dateOnly(last))) return true;
    return _contains(disabled, day);
  }

  FsCalendarNumberState _stateOf(DateTime d) {
    if (_isDisabledDay(d, firstDate, lastDate, disabledDays)) {
      return FsCalendarNumberState.disabled;
    }
    if (DateUtils.isSameDay(d, selectedDate)) {
      return FsCalendarNumberState.selected;
    }
    if (DateUtils.isSameDay(d, today)) return FsCalendarNumberState.today;
    return FsCalendarNumberState.default_;
  }

  @override
  Widget build(BuildContext context) {
    const cell = FsCalendarNumber.size;
    final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    // DateTime.weekday: 월 1 … 일 7 → 일요일 시작 칸 번호 0 … 6
    final leading = DateTime(month.year, month.month).weekday % 7;
    final rows = ((leading + daysInMonth) / 7).ceil();

    Widget dayCell(int index) {
      final day = index - leading + 1;
      if (day < 1 || day > daysInMonth) {
        return const SizedBox(width: cell, height: cell);
      }
      final date = DateTime(month.year, month.month, day);
      final hasDot1 = _contains(dot1Days, date);
      final hasDot2 = _contains(dot2Days, date);
      return FsCalendarNumber(
        state: _stateOf(date),
        number: '$day',
        hasRest: hasDot1 || hasDot2,
        dot1: hasDot1,
        dot2: hasDot2,
        onTap: onSelect == null ? null : () => onSelect!(date),
      );
    }

    Widget weekRow(List<Widget> children) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 7; i++) ...[
          if (i > 0) const SizedBox(width: FsSpacing.gapContentsSm),
          children[i],
        ],
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FsPickerMonth(
          dateText: '${month.year}년 ${month.month}월',
          onPrevTap: onPrevTap,
          onNextTap: onNextTap,
        ),
        // 토큰 대기: 시안 Calendar/Booking pt 20 (변수 연결 없음) → FsSpacing.gapContainerSm (20) 임시
        const SizedBox(height: FsSpacing.gapContainerSm),
        weekRow([
          for (final label in weekLabels)
            SizedBox(
              width: cell,
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: FsTypography.regularH8.copyWith(
                  color: FsColors.contentsTertiary,
                ),
              ),
            ),
        ]),
        const SizedBox(height: FsSpacing.gapContents3xl),
        for (var r = 0; r < rows; r++) ...[
          if (r > 0) const SizedBox(height: FsSpacing.gapContents3xl),
          weekRow([for (var c = 0; c < 7; c++) dayCell(r * 7 + c)]),
        ],
      ],
    );
  }
}
