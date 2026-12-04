import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden_helper.dart';

void main() {
  testWidgets(
    'FsCarouselDot · FsIndicator — 2165:8349 · 2165:8417 · 시안 2199:43119',
    (tester) async {
      const gap = SizedBox(height: FsSpacing.gapContainerSm);
      await pumpScreen(
        tester,
        Scaffold(
          backgroundColor: FsColors.surfacePrimary,
          body: Padding(
            padding: const EdgeInsets.all(FsSpacing.paddingContents2xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // carouselDot 5상태 (흰 점이 보이도록 어두운 바탕)
                ColoredBox(
                  color: FsRawColors.grey800,
                  child: Padding(
                    padding: const EdgeInsets.all(FsSpacing.paddingContentsSm),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final s in FsCarouselDotState.values) ...[
                          FsCarouselDot(state: s),
                          const SizedBox(width: FsSpacing.paddingContents3xl),
                        ],
                      ],
                    ),
                  ),
                ),
                gap,
                // carouselGroup dot01 … dot05 (7페이지)
                for (final i in const [0, 1, 3, 5, 6]) ...[
                  FsIndicator(count: 7, index: i),
                  gap,
                ],
                // 5페이지 이하 — More 없이 모두
                const FsIndicator(count: 3, index: 1),
                gap,
                // 광고 배너 흰 점 (시안 2199:43119 — 3개, 첫 점 현재)
                const ColoredBox(
                  color: FsRawColors.grey800,
                  child: Padding(
                    padding: EdgeInsets.all(FsSpacing.paddingContentsSm),
                    child: FsIndicator(count: 3, white: true),
                  ),
                ),
              ],
            ),
          ),
        ),
        size: const Size(240, 300),
      );
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/fs_indicator.png'),
      );
    },
  );
}
