import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 시안 프레임 높이 − 상태바 40 (기본 961.5 · 소속 없음 1110).

void main() {
  final cases = <(String, String, CommonHomeViewData, double)>[
    ('default', '18:2035', CommonSamples.home, 922),
    ('no_club', '18:2131', CommonSamples.noClub, 1070),
    // H1-N 프레임은 아래를 줄여 그렸다 — 'H1과 같은 틀' 이라 기본 높이로
    ('new_notice', '41:729', CommonSamples.newNotice, 922),
  ];
  for (final (state, node, data, height) in cases) {
    testWidgets('CommonHomeView $state — $node', (tester) async {
      await pumpScreen(
        tester,
        CommonHomeView(data: data),
        size: Size(360, height),
      );
      await expectLater(
        find.byType(CommonHomeView),
        matchesGoldenFile('goldens/common_home_view_$state.png'),
      );
    });
  }
}
