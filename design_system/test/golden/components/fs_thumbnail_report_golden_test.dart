import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden_helper.dart';

void main() {
  testWidgets('FsThumbnailReport — 2203:13964 · 시안 1693:47274', (tester) async {
    await pumpScreen(
      tester,
      const Scaffold(
        backgroundColor: FsColors.surfacePrimary,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: FsSpacing.paddingGlobal,
            vertical: FsSpacing.paddingContents2xl,
          ),
          child: Row(
            children: [
              FsThumbnailReport(),
              SizedBox(width: FsSpacing.gapContentsXl),
              FsThumbnailReport(title: '드라이버', data: '215.8m'),
            ],
          ),
        ),
      ),
      size: const Size(360, 170),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/fs_thumbnail_report.png'),
    );
  });
}
