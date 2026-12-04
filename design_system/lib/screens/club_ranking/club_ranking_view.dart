import 'package:flutter/material.dart';

import '../../components/tab/fs_tab.dart';
import '../../theme/fs_tokens.dart';
import '../club_home/contents/club_cover.dart';
import '../competition/contents/competition_parts.dart';
import 'contents/club_ranking_parts.dart';

/// C1 · C2 · C1-H 내부 랭킹에 보이는 값 (화면 뷰 약속).
class ClubRankingViewData {
  const ClubRankingViewData({
    required this.clubName,
    this.primaryBadgeText,
    this.isStaff = false,
    required this.tabTextList,
    this.selectedTabIndex = 1,
    required this.periodList,
    this.selectedPeriodIndex = 1,
    required this.categoryList,
    this.selectedCategoryIndex = 0,
    required this.noteText,
    required this.basisText,
    required this.pastRankingText,
    required this.descriptionText,
    required this.rankList,
    this.myRankTitleText,
    this.myRank,
  });

  final String clubName;
  final String? primaryBadgeText;

  /// 운영진 이상 — 커버 앱바에 CSV 저장 아이콘
  final bool isStaff;

  /// 홈 · 랭킹 · 대회 · 멤버
  final List<String> tabTextList;
  final int selectedTabIndex;

  /// 주간 · 월간 · 전체
  final List<String> periodList;
  final int selectedPeriodIndex;

  /// 종합 · 베스트 스코어 · 클럽 대회 · 대회 스코어 · 활동
  final List<ClubRankCategoryData> categoryList;
  final int selectedCategoryIndex;

  /// 점 · '종합 점수에 들어가는 부문이에요. …'
  final String noteText;

  /// '2026년 11월 · 11월 12일 15:47 기준'
  final String basisText;

  /// '지난 랭킹' — 누르면 C-P 기간 고르기
  final String pastRankingText;

  /// 부문 설명 — '부문별 (순위 인원 − 내 순위 + 1)점의 합. …'
  final String descriptionText;
  final List<ClubRankRowData> rankList;

  /// 아래 고정 '내 순위'. 확정된 지난 랭킹(C1-H)은 null — 영역 없음
  final String? myRankTitleText;
  final ClubRankRowData? myRank;
}

/// C1 내부 랭킹 종합 — 시안 20:153. C2 부문별 20:308 · C1-H 지난 달 확정 37:1357.
class ClubRankingView extends StatelessWidget {
  const ClubRankingView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onClubSwitchTap,
    this.onDownloadTap,
    this.onAlarmTap,
    this.onSettingTap,
    this.onTabTap,
    this.onPeriodTap,
    this.onCategoryTap,
    this.onPastRankingTap,
    this.onRowTap,
  });

  final ClubRankingViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onClubSwitchTap;
  final VoidCallback? onDownloadTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onSettingTap;
  final ValueChanged<int>? onTabTap;
  final ValueChanged<int>? onPeriodTap;
  final ValueChanged<int>? onCategoryTap;
  final VoidCallback? onPastRankingTap;
  final ValueChanged<int>? onRowTap;

  @override
  Widget build(BuildContext context) {
    final secondary = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    final bold = FsTypography.boldH12.copyWith(color: FsColors.contentsPrimary);
    final children = <Widget>[
      Row(
        children: [
          for (var i = 0; i < data.periodList.length; i++) ...[
            if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
            CompetitionChoiceChip(
              text: data.periodList[i],
              isSelected: i == data.selectedPeriodIndex,
              onTap: onPeriodTap == null ? null : () => onPeriodTap!(i),
            ),
          ],
        ],
      ),
      ClubRankCategoryTab(
        categoryList: data.categoryList,
        selectedIndex: data.selectedCategoryIndex,
        onTap: onCategoryTap,
      ),
      Row(
        children: [
          const ClubRankDot(),
          const SizedBox(width: FsSpacing.gapContentsSm),
          Expanded(child: Text(data.noteText, style: secondary)),
        ],
      ),
      Row(
        children: [
          Expanded(child: Text(data.basisText, style: bold)),
          const SizedBox(width: FsSpacing.gapContentsLg),
          GestureDetector(
            onTap: onPastRankingTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                Container(
                  // 시안 아이콘 자리 14 (아이콘 대기)
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    color: FsColors.contentsMuted,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContentsSm),
                Text(data.pastRankingText, style: bold),
              ],
            ),
          ),
        ],
      ),
      Text(data.descriptionText, style: secondary),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < data.rankList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsXs),
            ClubRankRow(
              data: data.rankList[i],
              onTap: onRowTap == null ? null : () => onRowTap!(i),
            ),
          ],
        ],
      ),
    ];

    final myRank = data.myRank;
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClubCover(
                    clubName: data.clubName,
                    primaryBadgeText: data.primaryBadgeText,
                    hasDownload: data.isStaff,
                    onBackTap: onBackTap,
                    onClubSwitchTap: onClubSwitchTap,
                    onDownloadTap: onDownloadTap,
                    onAlarmTap: onAlarmTap,
                    onSettingTap: onSettingTap,
                  ),
                  FsTabCombination(
                    type: FsTabCombinationType.normal,
                    tabs: data.tabTextList,
                    selectedIndex: data.selectedTabIndex,
                    onChange: onTabTap,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < children.length; i++) ...[
                          if (i > 0)
                            const SizedBox(height: FsSpacing.gapContents2xl),
                          children[i],
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (myRank != null && data.myRankTitleText != null)
            CompetitionBottomBar(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    data.myRankTitleText!,
                    style: FsTypography.boldC0L12.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsLg),
                  ClubRankRow(data: myRank),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
