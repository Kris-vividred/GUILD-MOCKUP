import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden_helper.dart';

/// 시안 1693:46897 "나의 샷 데이터" 3 × 3 (339 폭, 칸 113).
const _rows = [
  [('구질', '71.2m'), ('비거리', '215.8m'), ('캐리', '71.2m')],
  [('볼스피드', '29.5m/s'), ('발사각', '25.4°'), ('백스핀', '2331rpm')],
  [('최고 높이', null), ('방향각', null), ('사이드 스핀', null)],
];

void main() {
  testWidgets('FsClubDataCard — 2251:4037 · 시안 1693:48437', (tester) async {
    await pumpScreen(
      tester,
      Scaffold(
        backgroundColor: FsColors.surfacePrimary,
        body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FsSpacing.paddingGlobal,
            vertical: FsSpacing.paddingContents2xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 라이브러리 2상태 (108 × 108)
              const Row(
                children: [
                  FsClubDataCard(),
                  FsClubDataCard(underline: FsClubDataCardUnderline.disabled),
                ],
              ),
              // 시안 3 × 3 그리드 (Expanded 로 칸 113)
              for (final row in _rows)
                Row(
                  children: [
                    for (final (title, data) in row)
                      Expanded(
                        child: FsClubDataCard(
                          title: title,
                          data: data ?? '',
                          underline: data == null
                              ? FsClubDataCardUnderline.disabled
                              : FsClubDataCardUnderline.default_,
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
      size: const Size(375, 500),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/fs_club_data_card.png'),
    );
  });
}
