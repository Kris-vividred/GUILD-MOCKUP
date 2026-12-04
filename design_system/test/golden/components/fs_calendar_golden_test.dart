import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden_helper.dart';

/// 컴포넌트 골든 — 흰 바탕 위에 위부터 그린다.
Widget _board(List<Widget> children) => Scaffold(
  backgroundColor: FsColors.surfacePrimary,
  body: Padding(
    padding: const EdgeInsets.all(FsSpacing.paddingContents2xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final c in children) ...[
          c,
          const SizedBox(height: FsSpacing.gapContainerSm),
        ],
      ],
    ),
  ),
);

Widget _row(List<Widget> children) => Wrap(
  spacing: FsSpacing.gapContents3xl,
  runSpacing: FsSpacing.gapContents3xl,
  children: children,
);

void main() {
  testWidgets(
    'FsCalendarNumber · FsCalendarDayBooking 상태 — 2200:10733 · 2200:10754',
    (tester) async {
      const states = FsCalendarNumberState.values;
      await pumpScreen(
        tester,
        _board([
          // 1줄: 4상태 · 점 없음
          _row([for (final s in states) FsCalendarNumber(state: s)]),
          // 2줄: 4상태 · hasRest (dot1 · dot2 둘 다)
          _row([
            for (final s in states) FsCalendarNumber(state: s, hasRest: true),
          ]),
          // 3줄: dot1 만 · dot2 만 (라이브러리 좌표 그대로)
          _row(const [
            FsCalendarNumber(hasRest: true, dot2: false),
            FsCalendarNumber(hasRest: true, dot1: false),
            FsCalendarNumber(
              state: FsCalendarNumberState.selected,
              hasRest: true,
              dot1: false,
            ),
          ]),
          // 4줄: DayBooking 4상태
          _row([for (final s in states) FsCalendarDayBooking(state: s)]),
        ]),
        size: const Size(360, 420),
      );
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/fs_calendar_states.png'),
      );
    },
  );

  testWidgets('FsCalendar 월 그리드 — 시안 924:3015 Cont(924:3017)', (tester) async {
    // 시안은 "2026년 4월" 글자에 1일이 금요일인 배치 — 실제로는 2026년 5월 배치라
    // 날짜 배치를 맞추려고 5월로 그린다 (남은 차이: 헤더 글자 4월 ↔ 5월).
    DateTime d(int day) => DateTime(2026, 5, day);
    await pumpScreen(
      tester,
      Scaffold(
        backgroundColor: FsColors.surfacePrimary,
        body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FsSpacing.paddingContainerSm,
            vertical: FsSpacing.paddingContainerMd,
          ),
          child: Align(
            alignment: Alignment.topCenter,
            child: FsCalendar(
              month: d(1),
              today: d(12),
              selectedDate: d(15),
              firstDate: d(12),
              disabledDays: {d(14), d(18), d(25)},
              dot1Days: {d(4), d(11), d(14), d(18), d(25)},
              dot2Days: {d(15), d(21), d(27)},
              onSelect: (_) {},
              onPrevTap: () {},
            ),
          ),
        ),
      ),
      size: const Size(360, 480),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/fs_calendar_month_booking.png'),
    );
  });
}
