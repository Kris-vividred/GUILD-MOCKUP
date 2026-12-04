import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
/// 시트는 클럽 상세 대신 회색 바탕 아래쪽에 붙여 그린다.
Widget _sheet(Widget sheet) => Scaffold(
  backgroundColor: FsColors.surfaceSecondary,
  body: Align(alignment: Alignment.bottomCenter, child: sheet),
);

void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'report_sheet_default',
      '27:370',
      852,
      _sheet(const ReportSheet(data: ShareSamples.report)),
    ),
    (
      'report_sheet_notice',
      '36:819',
      852,
      _sheet(const ReportSheet(data: ShareSamples.reportNotice)),
    ),
    (
      'share_sheet_default',
      '28:8',
      852,
      _sheet(const ShareSheet(data: ShareSamples.share)),
    ),
    (
      'share_preview_view_default',
      '28:84',
      852,
      const SharePreviewView(data: ShareSamples.preview),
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
