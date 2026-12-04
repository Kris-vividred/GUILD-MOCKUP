import 'package:flutter/material.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/indicator/fs_indicator.dart';
import '../../theme/fs_tokens.dart';
import 'contents/club_bottom_navigation.dart';
import 'contents/common_home_cards.dart';

/// 대표 클럽 카드에 보이는 값 — null 이면 '클럽 시작하기' 카드.
class PrimaryClubData {
  const PrimaryClubData({
    required this.clubName,
    required this.primaryBadgeText,
    required this.summaryText,
    required this.noticeText,
    this.hasNewNotice = false,
  });

  final String clubName;
  final String primaryBadgeText;
  final String summaryText;
  final String noticeText;

  /// H1-N — 새 공지가 있으면 공지 줄을 굵고 진하게 (시안 41:750)
  final bool hasNewNotice;
}

/// 시상대 카드 한 장.
class PodiumData {
  const PodiumData({
    required this.rankText,
    required this.clubName,
    required this.scoreText,
    this.badgeTextList = const [],
    this.isFirst = false,
  });

  final String rankText;
  final String clubName;
  final String scoreText;

  /// 배지 글자 (예: '2개월째 1위', '이번 달 2위')
  final List<String> badgeTextList;

  /// 1위 카드 — 굵은 테두리 · 큰 엠블럼
  final bool isFirst;
}

/// 주변 아지트 대회 카드 한 장.
class CompetitionCardData {
  const CompetitionCardData({
    required this.nameText,
    required this.hostText,
    required this.statusText,
    required this.dDayText,
    this.myClubBadgeText,
  });

  final String nameText;

  /// '클럽 · 매장' 줄
  final String hostText;
  final String statusText;
  final String dDayText;

  /// 내 클럽 대회면 '내 클럽', 아니면 null
  final String? myClubBadgeText;
}

/// H1 공통 홈에 보이는 값 (화면 뷰 약속).
class CommonHomeViewData {
  const CommonHomeViewData({
    required this.titleText,
    required this.primaryClub,
    required this.startTitleText,
    required this.startDescriptionText,
    required this.startClubText,
    required this.inviteCodeText,
    this.recommendClub,
    required this.rankingTitleText,
    required this.baseTimeText,
    required this.viewAllText,
    required this.podiumList,
    required this.podiumIndex,
    required this.podiumCount,
    required this.regionTitleText,
    required this.regionBasisText,
    required this.regionDescriptionText,
    required this.updateTitleText,
    required this.updateList,
    required this.nearbyTitleText,
    required this.nearbyRegionText,
    required this.competitionList,
    required this.tabTextList,
    this.navSelectedIndex = 0,
    this.alarmBadgeText,
  });

  final String titleText;

  /// H1-N — 알림 아이콘 위 숫자 배지 (시안 81:4219). null 이면 숨김.
  final String? alarmBadgeText;
  final PrimaryClubData? primaryClub;

  // 소속 없음 카드 (H1_공통 홈 (소속 없음))
  final String startTitleText;
  final String startDescriptionText;
  final String startClubText;
  final String inviteCodeText;

  /// 소속 없음 카드의 추천 클럽 행 (없으면 숨김)
  final RecommendClubData? recommendClub;

  final String rankingTitleText;
  final String baseTimeText;
  final String viewAllText;
  final List<PodiumData> podiumList;
  final int podiumIndex;
  final int podiumCount;

  final String regionTitleText;
  final String regionBasisText;
  final String regionDescriptionText;

  final String updateTitleText;
  final List<String> updateList;

  final String nearbyTitleText;
  final String nearbyRegionText;

  /// 최대 3개 (기획서 H1)
  final List<CompetitionCardData> competitionList;

  final List<String> tabTextList;
  final int navSelectedIndex;
}

/// H1 공통 홈 — 시안 FRIENDS-SCREEN-GUILD Wireframe 18:2035.
///
/// 보이는 값은 [data], 동작은 콜백으로만 내보낸다 (화면 이동 · 데이터 없음).
class CommonHomeView extends StatelessWidget {
  const CommonHomeView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onAlarmTap,
    this.onPrimaryClubTap,
    this.onStartClubTap,
    this.onInviteCodeTap,
    this.onRecommendClubTap,
    this.onViewAllTap,
    this.onPodiumTap,
    this.onRegionCardTap,
    this.onCompetitionTap,
    this.onNavTap,
    this.onNavBackTap,
  });

  final CommonHomeViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onPrimaryClubTap;
  final VoidCallback? onStartClubTap;
  final VoidCallback? onInviteCodeTap;
  final VoidCallback? onRecommendClubTap;
  final VoidCallback? onViewAllTap;
  final ValueChanged<int>? onPodiumTap;
  final VoidCallback? onRegionCardTap;
  final ValueChanged<int>? onCompetitionTap;
  final ValueChanged<int>? onNavTap;
  final VoidCallback? onNavBackTap;

  @override
  Widget build(BuildContext context) {
    final club = data.primaryClub;
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          Stack(
            children: [
              FsAppBar(
                state: FsAppBarState.center,
                titleText: data.titleText,
                hasIconRight2nd: false,
                iconRight1st: FsAssets.alertSolid,
                iconRight1stColor: FsColors.contentsTertiary,
                onIconLeft: onBackTap,
                onIconRight1st: onAlarmTap,
              ),
              if (data.alarmBadgeText != null)
                Positioned(
                  // 시안 81:4219 — 알림 아이콘 오른쪽 위에 겹침 (토큰 대기)
                  top: 8,
                  right: 10,
                  child: IgnorePointer(
                    child: FsBadge(text: data.alarmBadgeText!),
                  ),
                ),
            ],
          ),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    FsSpacing.paddingContentsXl,
                    FsSpacing.paddingContentsXl,
                    FsSpacing.paddingContentsXl,
                    // 하단 탭(58) 위로 마지막 콘텐츠가 올라오게 — 콘텐츠 끝 여백
                    FsSpacing.paddingScreenBottom + 58,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (club != null)
                        PrimaryClubCard(club: club, onTap: onPrimaryClubTap)
                      else
                        StartClubCard(
                          titleText: data.startTitleText,
                          descriptionText: data.startDescriptionText,
                          startClubText: data.startClubText,
                          inviteCodeText: data.inviteCodeText,
                          recommendClub: data.recommendClub,
                          onRecommendClubTap: onRecommendClubTap,
                          onStartClubTap: onStartClubTap,
                          onInviteCodeTap: onInviteCodeTap,
                        ),
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      SectionHeader(
                        titleText: data.rankingTitleText,
                        subText: data.baseTimeText,
                        actionText: data.viewAllText,
                        onActionTap: onViewAllTap,
                      ),
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      _Podium(data: data, onPodiumTap: onPodiumTap),
                      if (data.podiumCount >= 2)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            0,
                            FsSpacing.paddingContentsSm,
                            0,
                            FsSpacing.paddingContentsXl,
                          ),
                          child: Center(
                            child: FsIndicator(
                              count: data.podiumCount,
                              index: data.podiumIndex,
                            ),
                          ),
                        ),
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      RegionCard(
                        titleText: data.regionTitleText,
                        basisText: data.regionBasisText,
                        descriptionText: data.regionDescriptionText,
                        onTap: onRegionCardTap,
                      ),
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      SectionHeader(titleText: data.updateTitleText),
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      UpdateList(updateList: data.updateList),
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      SectionHeader(
                        titleText: data.nearbyTitleText,
                        subText: data.nearbyRegionText,
                      ),
                      for (var i = 0; i < data.competitionList.length; i++) ...[
                        const SizedBox(height: FsSpacing.gapContents2xl),
                        CompetitionCard(
                          data: data.competitionList[i],
                          onTap: onCompetitionTap == null
                              ? null
                              : () => onCompetitionTap!(i),
                        ),
                      ],
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: ClubBottomNavigation(
                    tabTextList: data.tabTextList,
                    selectedIndex: data.navSelectedIndex,
                    onTabTap: onNavTap,
                    onBackTap: onNavBackTap,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  const _Podium({required this.data, this.onPodiumTap});

  final CommonHomeViewData data;
  final ValueChanged<int>? onPodiumTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < data.podiumList.length; i++) ...[
              if (i > 0) const SizedBox(width: FsSpacing.gapContentsMd),
              PodiumCard(
                data: data.podiumList[i],
                onTap: onPodiumTap == null ? null : () => onPodiumTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
