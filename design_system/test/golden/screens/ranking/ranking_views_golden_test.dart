import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'ranking_view_national_monthly',
      '19:1073',
      1540,
      const RankingView(data: RankingSamples.nationalMonthly),
    ),
    (
      'ranking_view_national_yearly',
      '19:1267',
      750,
      const RankingView(data: RankingSamples.nationalYearly),
    ),
    (
      'ranking_view_region_preparing',
      '19:1366',
      852,
      const RankingView(
        data: RankingSamples.regionPreparing,
        viewState: ViewState.empty,
      ),
    ),
    (
      'ranking_view_region_ranking',
      '19:1409',
      852,
      const RankingView(data: RankingSamples.regionRanking),
    ),
    (
      'region_top_view_default',
      '19:1494',
      1104,
      const RegionTopView(data: RankingSamples.regionTop),
    ),
    (
      'score_criteria_popup_default',
      '19:1644',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(
          child: ScoreCriteriaPopup(data: RankingSamples.scoreCriteria),
        ),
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
