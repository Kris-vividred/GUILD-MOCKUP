import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden_helper.dart';

/// 시안 랭킹보드 (1140:962 · 1654:39321) — 나 + 다른 사람 (303 폭, 줄 간격 20).
const _people = [
  ('1', '지나태윤', '68타'),
  ('2', '쏭크리스탈', '68타'),
  ('3', '다다제이', '70타'),
  ('4', '밤토리엄늬', '73타'),
  ('5', '청라동버디땅콩', '74타'),
];

void main() {
  testWidgets('FsRankingListSingle — 3420:5994 · 시안 1140:863 · 1140:962', (
    tester,
  ) async {
    const gap = SizedBox(height: FsSpacing.gapContainerSm);
    await pumpScreen(
      tester,
      Scaffold(
        backgroundColor: FsColors.surfacePrimary,
        body: Padding(
          padding: const EdgeInsets.all(FsSpacing.paddingGlobal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 라이브러리 기본 (324 폭) · 모든 속성 켬
              const SizedBox(width: 324, child: FsRankingListSingle()),
              gap,
              // 속성 끄기 — hasLuckIcon · hasResult · hasStroke
              const SizedBox(
                width: 324,
                child: FsRankingListSingle(
                  hasLuckIcon: false,
                  hasResult: false,
                ),
              ),
              gap,
              const SizedBox(
                width: 324,
                child: FsRankingListSingle(
                  nickname: '아주아주긴닉네임이말줄임으로잘리는지',
                  hasStroke: false,
                ),
              ),
              gap,
              // 시안 랭킹보드 (303 폭)
              SizedBox(
                width: 303,
                child: Column(
                  children: [
                    const FsRankingListSingle(
                      ranking: '99',
                      nickname: '김프로24',
                      hasLuckIcon: false,
                      hasResult: false,
                      valueStroke: '112타',
                      isMe: true,
                    ),
                    for (final (rank, name, stroke) in _people) ...[
                      gap,
                      FsRankingListSingle(
                        ranking: rank,
                        nickname: name,
                        hasLuckIcon: false,
                        hasResult: false,
                        valueStroke: stroke,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      size: const Size(360, 500),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/fs_ranking_list_single.png'),
    );
  });
}
