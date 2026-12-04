import 'package:flutter/material.dart';

import '../../components/button/fs_button.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/tab/fs_tab.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../club_home/contents/club_cover.dart';

/// 대회 목록 카드 한 장.
class CompetitionListItemData {
  const CompetitionListItemData({
    required this.typeBadgeText,
    required this.placeBadgeText,
    required this.titleText,
    required this.holeText,
    required this.statusText,
    this.isOngoing = false,
    this.dDayText,
    required this.periodText,
    required this.resultText,
  });

  /// '스트로크'
  final String typeBadgeText;

  /// '모든 매장' · '아지트'
  final String placeBadgeText;
  final String titleText;

  /// '18홀'
  final String holeText;

  /// '진행 중' · '진행 예정' · '종료'
  final String statusText;

  /// 진행 중이면 상태 글자를 굵고 진하게
  final bool isOngoing;

  /// 'D-18' — 끝난 대회는 null
  final String? dDayText;

  /// '11/1~11/30'
  final String periodText;

  /// '참가 10명 · 9위' · '완주 6명 · 6위'
  final String resultText;
}

/// D1 대회 목록에 보이는 값 (화면 뷰 약속).
class CompetitionListViewData {
  const CompetitionListViewData({
    required this.clubName,
    this.primaryBadgeText,
    required this.tabTextList,
    this.selectedTabIndex = 2,
    this.isStaff = false,
    required this.quotaText,
    required this.quotaSubText,
    required this.openText,
    required this.filterTextList,
    required this.selectedFilterIndex,
    required this.competitionList,
    required this.guideText,
    this.toastText,
  });

  /// 아래 토스트 — '대회를 취소했어요. …' (D1-C)
  final String? toastText;

  final String clubName;
  final String? primaryBadgeText;

  /// 홈 · 랭킹 · 대회 · 멤버
  final List<String> tabTextList;
  final int selectedTabIndex;

  /// 운영진 이상 — 위 개설 카드가 보인다
  final bool isStaff;

  /// '이번 달 일반 대회 2/4회'
  final String quotaText;

  /// '아지트 대회 1/4회 · 별도 집계'
  final String quotaSubText;

  /// '+ 대회 개설'
  final String openText;

  /// 진행 중 · 진행 예정 · 종료
  final List<String> filterTextList;
  final int selectedFilterIndex;
  final List<CompetitionListItemData> competitionList;

  /// 'Tup2·Q 대회 목록에서 …' 안내
  final String guideText;
}

/// D1 대회 목록 — 시안 Wireframe 19:749 (진행 중) · 19:856 (종료 필터).
class CompetitionListView extends StatelessWidget {
  const CompetitionListView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onClubSwitchTap,
    this.onAlarmTap,
    this.onSettingTap,
    this.onTabTap,
    this.onOpenTap,
    this.onFilterTap,
    this.onCompetitionTap,
  });

  final CompetitionListViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onClubSwitchTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onSettingTap;
  final ValueChanged<int>? onTabTap;
  final VoidCallback? onOpenTap;
  final ValueChanged<int>? onFilterTap;
  final ValueChanged<int>? onCompetitionTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      if (data.isStaff)
        _QuotaCard(
          quotaText: data.quotaText,
          quotaSubText: data.quotaSubText,
          openText: data.openText,
          onOpenTap: onOpenTap,
        ),
      Row(
        children: [
          for (var i = 0; i < data.filterTextList.length; i++) ...[
            if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
            FsFilter(
              state: i == data.selectedFilterIndex
                  ? FsFilterState.sel
                  : FsFilterState.nor,
              chipsTextA: data.filterTextList[i],
              hasChipsTextB: false,
              hasSymbol: false,
              onTap: onFilterTap == null ? null : () => onFilterTap!(i),
            ),
          ],
        ],
      ),
      for (var i = 0; i < data.competitionList.length; i++)
        _CompetitionCard(
          data: data.competitionList[i],
          onTap: onCompetitionTap == null ? null : () => onCompetitionTap!(i),
        ),
      Text(
        data.guideText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                bottom: FsSpacing.paddingScreenBottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClubCover(
                    clubName: data.clubName,
                    primaryBadgeText: data.primaryBadgeText,
                    onBackTap: onBackTap,
                    onClubSwitchTap: onClubSwitchTap,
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
          if (data.toastText != null)
            Positioned(
              // 허브 토스트 자리 — 아래 40 · 좌우 12
              left: FsSpacing.paddingContentsMd,
              right: FsSpacing.paddingContentsMd,
              bottom: FsSpacing.paddingScreenBottom,
              child: FsToast(textNotice: data.toastText!),
            ),
        ],
      ),
    );
  }
}

/// 운영진 개설 카드 — 이번 달 개설 횟수 · '+ 대회 개설' (시안 19:694).
class _QuotaCard extends StatelessWidget {
  const _QuotaCard({
    required this.quotaText,
    required this.quotaSubText,
    required this.openText,
    this.onOpenTap,
  });

  final String quotaText;
  final String quotaSubText;
  final String openText;
  final VoidCallback? onOpenTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: FsColors.contentsMuted,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quotaText,
                  style: FsTypography.boldH12.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsXs),
                Text(
                  quotaSubText,
                  style: FsTypography.mediumC1.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          FsButton(size: FsButtonSize.sm, btnText: openText, onTap: onOpenTap),
        ],
      ),
    );
  }
}

/// 대회 카드 — 배지 두 개 · 이름 · 홀 · 상태 줄 · 결과 (시안 19:716).
class _CompetitionCard extends StatelessWidget {
  const _CompetitionCard({required this.data, this.onTap});

  final CompetitionListItemData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[
      Row(
        children: [
          FsBadge(text: data.typeBadgeText),
          const SizedBox(width: FsSpacing.gapContentsMd),
          FsBadge(color: FsBadgeColor.grey300, text: data.placeBadgeText),
        ],
      ),
      Text(
        data.titleText,
        style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
      ),
      Text(
        data.holeText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Row(
        children: [
          Text(
            data.statusText,
            style: data.isOngoing
                ? FsTypography.boldC0L12.copyWith(
                    color: FsColors.contentsPrimary,
                  )
                : FsTypography.mediumC1.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
          ),
          if (data.dDayText != null) ...[
            const SizedBox(width: FsSpacing.gapContentsMd),
            Text(
              data.dDayText!,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ],
          const Spacer(),
          Text(
            data.periodText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
      Text(
        data.resultText,
        style: FsTypography.regularH11.copyWith(
          color: FsColors.contentsPrimary,
        ),
      ),
    ];
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
        decoration: BoxDecoration(
          border: Border.all(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: FsSpacing.gapContentsMd),
              rows[i],
            ],
          ],
        ),
      ),
    );
  }
}
