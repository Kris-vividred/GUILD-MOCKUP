import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'club_ranking_view_total',
      '20:153',
      995,
      const ClubRankingView(data: ClubRankingSamples.total),
    ),
    (
      'club_ranking_view_best',
      '20:308',
      991,
      const ClubRankingView(data: ClubRankingSamples.best),
    ),
    (
      'club_ranking_view_history',
      '37:1357',
      887,
      const ClubRankingView(data: ClubRankingSamples.history),
    ),
    (
      'ranking_period_sheet_default',
      '20:487',
      815,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: RankingPeriodSheet(data: ClubRankingSamples.periodSheet),
        ),
      ),
    ),
    (
      'ranking_export_view_default',
      '20:556',
      864,
      const RankingExportView(data: ClubRankingSamples.export),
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
