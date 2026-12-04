import 'package:flutter/material.dart';

import '../../../components/chips/fs_chips.dart';
import '../../../theme/fs_tokens.dart';
import '../../competition/contents/competition_parts.dart';

/// 내부 랭킹 한 줄 — 시안 C1 20:95 · C2 20:254 · C1-H 37:1444.
class ClubRankRowData {
  const ClubRankRowData({
    this.rankText,
    this.isTopRank = false,
    this.changeText,
    required this.name,
    this.hasAward = true,
    this.badgeText,
    this.subText,
    required this.scoreText,
    this.isMine = false,
    this.isMuted = false,
  });

  /// 순위 — 기록 없는 멤버는 null (빈칸)
  final String? rankText;

  /// 1~3위 — 순위를 회색 원 24로 그린다
  final bool isTopRank;

  /// 등락 — '–' · '↓1' · 'NEW'. 확정된 지난 랭킹(C1-H)은 null (칸 없음)
  final String? changeText;
  final String name;
  final bool hasAward;

  /// 이름 옆 연한 배지 — '주간 1위 2회' · '탈퇴함'
  final String? badgeText;

  /// 이름 아래 부문별 순위 — '베스트 1위 · 대회 스코어 1위'. 부문 탭(C2)은 없음
  final String? subText;

  /// '83점' · '65타' · '기록 없음'
  final String scoreText;

  /// 내 줄 — 회색 바탕 · 이름 굵게
  final bool isMine;

  /// 기록 없음 — 이름 · 점수 회색 보통 글자
  final bool isMuted;
}

/// 내부 랭킹 순위 행.
class ClubRankRow extends StatelessWidget {
  const ClubRankRow({super.key, required this.data, this.onTap});

  final ClubRankRowData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final rankText = data.rankText;
    final changeText = data.changeText;
    final nameColor = data.isMuted
        ? FsColors.contentsSecondary
        : FsColors.contentsPrimary;
    final small = FsTypography.regularC3L13.copyWith(
      color: FsColors.contentsSecondary,
    );
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsXs),
        decoration: BoxDecoration(
          color: data.isMine ? FsColors.contentsMuted : null,
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              child: rankText == null
                  ? null
                  : data.isTopRank
                  ? Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: FsColors.contentsMuted,
                        shape: BoxShape.circle,
                      ),
                      child: Text(rankText, style: small),
                    )
                  : Text(
                      rankText,
                      textAlign: TextAlign.center,
                      style: FsTypography.boldH6.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            if (changeText != null) ...[
              SizedBox(
                width: 28,
                child: Text(
                  changeText,
                  textAlign: TextAlign.center,
                  style: small,
                ),
              ),
              const SizedBox(width: FsSpacing.gapContentsLg),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: AwardName(
                          name: data.name,
                          hasAward: data.hasAward,
                          style:
                              (data.isMine
                                      ? FsTypography.boldH6
                                      : FsTypography.regularH8)
                                  .copyWith(color: nameColor),
                        ),
                      ),
                      if (data.badgeText != null) ...[
                        const SizedBox(width: FsSpacing.gapContentsMd),
                        FsBadge(
                          color: FsBadgeColor.grey300,
                          text: data.badgeText!,
                        ),
                      ],
                    ],
                  ),
                  if (data.subText != null) ...[
                    const SizedBox(height: FsSpacing.gapContentsXs),
                    Text(
                      data.subText!,
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Text(
              data.scoreText,
              style: data.isMuted
                  ? FsTypography.regularH8.copyWith(
                      color: FsColors.contentsSecondary,
                    )
                  : FsTypography.boldH6.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 부문 탭 한 칸.
class ClubRankCategoryData {
  const ClubRankCategoryData({required this.text, this.hasDot = false});

  final String text;

  /// 종합 점수에 들어가는 부문 — 이름 옆 점 5
  final bool hasDot;
}

/// 부문 탭(가로 스크롤) — 13 글자 · 고르면 굵게 · 아래 2 선 (시안 20:75).
class ClubRankCategoryTab extends StatelessWidget {
  const ClubRankCategoryTab({
    super.key,
    required this.categoryList,
    required this.selectedIndex,
    this.onTap,
  });

  final List<ClubRankCategoryData> categoryList;
  final int selectedIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < categoryList.length; i++) ...[
              if (i > 0) const SizedBox(width: FsSpacing.gapContents3xl),
              _CategoryItem(
                data: categoryList[i],
                isSelected: i == selectedIndex,
                onTap: onTap == null ? null : () => onTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({
    required this.data,
    required this.isSelected,
    this.onTap,
  });

  final ClubRankCategoryData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: IntrinsicWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: FsSpacing.paddingContents3xs),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  data.text,
                  style: isSelected
                      ? FsTypography.boldH12.copyWith(
                          color: FsColors.contentsPrimary,
                        )
                      : FsTypography.regularH11.copyWith(
                          color: FsColors.contentsSecondary,
                        ),
                ),
                if (data.hasDot) ...[
                  const SizedBox(width: FsSpacing.gapContentsSm),
                  const ClubRankDot(),
                ],
              ],
            ),
            const SizedBox(height: FsSpacing.gapContentsLg),
            Container(
              height: 2,
              color: isSelected ? FsRawColors.grey800 : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

/// 점 5 — 종합에 들어가는 부문 표시 (시안 gray/800).
class ClubRankDot extends StatelessWidget {
  const ClubRankDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 5,
      height: 5,
      decoration: const BoxDecoration(
        color: FsRawColors.grey800,
        shape: BoxShape.circle,
      ),
    );
  }
}
