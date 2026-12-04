import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'competition_list_view_ongoing',
      '19:749',
      987,
      const CompetitionListView(data: CompetitionSamples.listOngoing),
    ),
    (
      'competition_list_view_ended',
      '19:856',
      1005,
      const CompetitionListView(data: CompetitionSamples.listEnded),
    ),
    (
      'competition_detail_view_default',
      '19:408',
      858,
      const CompetitionDetailView(data: CompetitionSamples.detail),
    ),
    (
      'competition_result_view_default',
      '19:486',
      858,
      const CompetitionResultView(data: CompetitionSamples.result),
    ),
    (
      'competition_create_view_default',
      '19:611',
      1448,
      const CompetitionCreateView(data: CompetitionSamples.create),
    ),
    (
      'competition_create_confirm_view_default',
      '19:655',
      858,
      const CompetitionCreateConfirmView(
        data: CompetitionSamples.createConfirm,
      ),
    ),
  ];
  for (final (name, node, frameHeight, view) in cases) {
    testWidgets('$name — $node', (tester) async {
      await pumpScreen(tester, view, size: Size(360, frameHeight - 40));
      await expectLater(
        find.byWidget(view),
        matchesGoldenFile('goldens/$name.png'),
      );
    });
  }
}
