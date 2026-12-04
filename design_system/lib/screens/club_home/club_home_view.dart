import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/tab/fs_tab.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/club_bottom_navigation.dart';

/// 공지 카드 한 장.
class ClubNoticeData {
  const ClubNoticeData({
    required this.titleText,
    required this.bodyText,
    required this.metaText,
    this.isPinned = false,
  });

  final String titleText;

  /// 카드에서는 세 줄까지 — 전체는 B1-N 공지 보기
  final String bodyText;

  /// '김마스터 · 11/6'
  final String metaText;

  /// 고정 공지 — 회색 카드 · 핀 아이콘
  final bool isPinned;
}

/// 진행 중 대회 카드 한 장.
class ClubCompetitionData {
  const ClubCompetitionData({
    required this.titleText,
    required this.infoText,
    required this.statusText,
    this.badgeText,
  });

  final String titleText;

  /// '18홀 · 스트로크 · D-18'
  final String infoText;

  /// '참가 10명 · 9위'
  final String statusText;

  /// 아지트 대회면 '아지트'
  final String? badgeText;
}

/// 활동 한 줄.
class ClubActivityData {
  const ClubActivityData({required this.text, required this.dateText});

  final String text;
  final String dateText;
}

/// B1 내 클럽 홈에 보이는 값 (화면 뷰 약속).
class ClubHomeViewData {
  const ClubHomeViewData({
    required this.clubName,
    this.primaryBadgeText,
    required this.tabTextList,
    this.selectedTabIndex = 0,
    this.isStaff = false,
    required this.noticeTitleText,
    required this.writeNoticeText,
    required this.noticeList,
    required this.competitionTitleText,
    required this.openCompetitionText,
    required this.leaderboardText,
    required this.competitionList,
    required this.monthlyTitleText,
    required this.monthlyMemberName,
    required this.monthlyRankText,
    required this.activityTitleText,
    required this.activitySubText,
    required this.activityList,
    required this.navTextList,
  });

  final String clubName;

  /// 대표 클럽이면 '대표', 아니면 null
  final String? primaryBadgeText;

  /// 홈 · 랭킹 · 대회 · 멤버
  final List<String> tabTextList;
  final int selectedTabIndex;

  /// 운영진 이상 — 공지 쓰기 · 공지 메뉴(…) · 대회 개설이 보인다
  final bool isStaff;

  final String noticeTitleText;
  final String writeNoticeText;
  final List<ClubNoticeData> noticeList;

  final String competitionTitleText;
  final String openCompetitionText;
  final String leaderboardText;
  final List<ClubCompetitionData> competitionList;

  /// '10월 이달의 멤버'
  final String monthlyTitleText;
  final String monthlyMemberName;
  final String monthlyRankText;

  final String activityTitleText;

  /// '클럽 소식이 자동으로 올라와요'
  final String activitySubText;
  final List<ClubActivityData> activityList;

  final List<String> navTextList;
}

/// B1 내 클럽 홈 — 시안 Wireframe 18:130.
///
/// 보이는 값은 [data], 동작은 콜백으로만 내보낸다.
class ClubHomeView extends StatelessWidget {
  const ClubHomeView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onClubSwitchTap,
    this.onAlarmTap,
    this.onSettingTap,
    this.onTabTap,
    this.onWriteNoticeTap,
    this.onNoticeTap,
    this.onNoticeMenuTap,
    this.onOpenCompetitionTap,
    this.onLeaderboardTap,
    this.onActivityTap,
    this.onNavTap,
    this.onNavBackTap,
  });

  final ClubHomeViewData data;
  final VoidCallback? onBackTap;

  /// 제목(클럽 이름 ⌄) — B2 클럽 전환 시트
  final VoidCallback? onClubSwitchTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onSettingTap;
  final ValueChanged<int>? onTabTap;
  final VoidCallback? onWriteNoticeTap;
  final ValueChanged<int>? onNoticeTap;
  final ValueChanged<int>? onNoticeMenuTap;
  final VoidCallback? onOpenCompetitionTap;
  final ValueChanged<int>? onLeaderboardTap;
  final ValueChanged<int>? onActivityTap;
  final ValueChanged<int>? onNavTap;
  final VoidCallback? onNavBackTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FsColors.backgroundPrimary,
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(
              // 하단 탭(58) 위로 마지막 콘텐츠가 올라오게
              bottom: FsSpacing.paddingScreenBottom + 58,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Cover(
                  data: data,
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
                  child: _Body(
                    data: data,
                    onWriteNoticeTap: onWriteNoticeTap,
                    onNoticeTap: onNoticeTap,
                    onNoticeMenuTap: onNoticeMenuTap,
                    onOpenCompetitionTap: onOpenCompetitionTap,
                    onLeaderboardTap: onLeaderboardTap,
                    onActivityTap: onActivityTap,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClubBottomNavigation(
              tabTextList: data.navTextList,
              onTabTap: onNavTap,
              onBackTap: onNavBackTap,
            ),
          ),
        ],
      ),
    );
  }
}

/// 위 커버 240 (회색 자리) · 투명 앱바 · 클럽 이름 ⌄ · 대표 배지 (시안 137:27303).
class _Cover extends StatelessWidget {
  const _Cover({
    required this.data,
    this.onBackTap,
    this.onClubSwitchTap,
    this.onAlarmTap,
    this.onSettingTap,
  });

  final ClubHomeViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onClubSwitchTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onSettingTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      // 시안 커버 이미지 자리 240 (토큰 대기)
      height: 240,
      color: FsColors.contentsMuted,
      alignment: Alignment.topCenter,
      child: Stack(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            theme: FsAppBarTheme.transparentLight,
            // 제목 자리에 배지가 붙어 허브 앱바 제목 대신 아래 Row 로 그린다
            hasTitle: false,
            iconRight1st: FsAssets.alertSolid,
            iconRight2nd: FsAssets.appbarSetting,
            onIconLeft: onBackTap,
            onIconRight1st: onAlarmTap,
            onIconRight2nd: onSettingTap,
          ),
          Positioned.fill(
            child: Center(
              child: GestureDetector(
                onTap: onClubSwitchTap,
                behavior: HitTestBehavior.opaque,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      data.clubName,
                      style: FsTypography.boldH4.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                    const SizedBox(width: FsSpacing.gapContentsXs),
                    SvgPicture.asset(
                      FsAssets.sortBlackMore,
                      colorFilter: const ColorFilter.mode(
                        FsColors.contentsPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    if (data.primaryBadgeText != null) ...[
                      const SizedBox(width: FsSpacing.gapContentsSm),
                      FsBadge(
                        color: FsBadgeColor.brand,
                        text: data.primaryBadgeText!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.data,
    this.onWriteNoticeTap,
    this.onNoticeTap,
    this.onNoticeMenuTap,
    this.onOpenCompetitionTap,
    this.onLeaderboardTap,
    this.onActivityTap,
  });

  final ClubHomeViewData data;
  final VoidCallback? onWriteNoticeTap;
  final ValueChanged<int>? onNoticeTap;
  final ValueChanged<int>? onNoticeMenuTap;
  final VoidCallback? onOpenCompetitionTap;
  final ValueChanged<int>? onLeaderboardTap;
  final ValueChanged<int>? onActivityTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _Header(
        titleText: data.noticeTitleText,
        actionText: data.isStaff ? data.writeNoticeText : null,
        onActionTap: onWriteNoticeTap,
      ),
      for (var i = 0; i < data.noticeList.length; i++)
        _NoticeCard(
          data: data.noticeList[i],
          showMenu: data.isStaff,
          onTap: onNoticeTap == null ? null : () => onNoticeTap!(i),
          onMenuTap: onNoticeMenuTap == null ? null : () => onNoticeMenuTap!(i),
        ),
      _Header(
        titleText: data.competitionTitleText,
        actionText: data.isStaff ? data.openCompetitionText : null,
        onActionTap: onOpenCompetitionTap,
      ),
      for (var i = 0; i < data.competitionList.length; i++)
        _CompetitionCard(
          data: data.competitionList[i],
          leaderboardText: data.leaderboardText,
          onLeaderboardTap: onLeaderboardTap == null
              ? null
              : () => onLeaderboardTap!(i),
        ),
      _Header(titleText: data.monthlyTitleText),
      _MonthlyMemberCard(
        nameText: data.monthlyMemberName,
        rankText: data.monthlyRankText,
      ),
      Row(
        children: [
          Text(
            data.activityTitleText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Text(
            data.activitySubText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
      Column(
        children: [
          for (var i = 0; i < data.activityList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsSm),
            _ActivityRow(
              data: data.activityList[i],
              onTap: onActivityTap == null ? null : () => onActivityTap!(i),
            ),
          ],
        ],
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: FsSpacing.gapContents2xl),
          children[i],
        ],
      ],
    );
  }
}

/// 구역 제목 줄 — 왼쪽 제목 · 오른쪽 운영진 동작 (공지 쓰기 · 대회 개설).
class _Header extends StatelessWidget {
  const _Header({required this.titleText, this.actionText, this.onActionTap});

  final String titleText;
  final String? actionText;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            titleText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onActionTap,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(FsSpacing.paddingContents3xs),
              child: Row(
                children: [
                  const _Dot(size: 14),
                  const SizedBox(width: FsSpacing.gapContentsSm),
                  Text(
                    actionText!,
                    style: FsTypography.boldH12.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// 시안 'ph' — 아이콘 자리 회색 원.
class _Dot extends StatelessWidget {
  const _Dot({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: FsColors.contentsMuted,
        shape: BoxShape.circle,
      ),
    );
  }
}

/// 공지 카드 — 고정 공지는 회색 바탕 · 핀 (시안 18:46 · 18:55).
class _NoticeCard extends StatelessWidget {
  const _NoticeCard({
    required this.data,
    required this.showMenu,
    this.onTap,
    this.onMenuTap,
  });

  final ClubNoticeData data;
  final bool showMenu;
  final VoidCallback? onTap;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: _Card(
        isFilled: data.isPinned,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (data.isPinned) ...[
                  SvgPicture.asset(
                    FsAssets.locationPinThin,
                    width: 14,
                    height: 14,
                    colorFilter: const ColorFilter.mode(
                      FsColors.contentsPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: FsSpacing.gapContentsMd),
                ],
                Expanded(
                  child: Text(
                    data.titleText,
                    style: FsTypography.boldH6.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
                if (showMenu)
                  GestureDetector(
                    onTap: onMenuTap,
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: FsSpacing.paddingContents3xs,
                      ),
                      child: Text(
                        '…',
                        style: FsTypography.boldH6.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: FsSpacing.gapContentsMd),
            Text(
              data.bodyText,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: FsTypography.regularH11.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsMd),
            Text(
              data.metaText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 진행 중 대회 카드 — 오른쪽 아래 '리더보드' 알약 (시안 18:73 · 18:84).
class _CompetitionCard extends StatelessWidget {
  const _CompetitionCard({
    required this.data,
    required this.leaderboardText,
    this.onLeaderboardTap,
  });

  final ClubCompetitionData data;
  final String leaderboardText;
  final VoidCallback? onLeaderboardTap;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (data.badgeText != null) ...[
                  FsBadge(color: FsBadgeColor.grey300, text: data.badgeText!),
                  const SizedBox(height: FsSpacing.gapContentsSm),
                ],
                Text(
                  data.titleText,
                  style: FsTypography.boldH6.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsSm),
                Text(
                  data.infoText,
                  style: FsTypography.mediumC1.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsSm),
                Text(
                  data.statusText,
                  style: FsTypography.regularH11.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          GestureDetector(
            onTap: onLeaderboardTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: FsSpacing.paddingContentsMd,
                vertical: FsSpacing.paddingContents2xs,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: FsColors.contentsSecondary,
                  width: FsStroke.default_,
                ),
                borderRadius: BorderRadius.circular(FsRadius.full),
              ),
              child: Text(
                leaderboardText,
                style: FsTypography.boldC0L12.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 이달의 멤버 — 회색 카드 · 트로피 (시안 18:94).
class _MonthlyMemberCard extends StatelessWidget {
  const _MonthlyMemberCard({required this.nameText, required this.rankText});

  final String nameText;
  final String rankText;

  @override
  Widget build(BuildContext context) {
    return _Card(
      isFilled: true,
      child: Row(
        children: [
          SizedBox(
            width: 36,
            height: 36,
            child: Center(child: SvgPicture.asset(FsAssets.trophy3)),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nameText,
                style: FsTypography.boldH6.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
              const SizedBox(height: FsSpacing.gapContentsXs),
              Text(
                rankText,
                style: FsTypography.mediumC1.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 활동 한 줄 — 종류 아이콘 자리 · 문장 · 날짜 (시안 18:101).
class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.data, this.onTap});

  final ClubActivityData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContents3xs,
        ),
        child: Row(
          children: [
            const _Dot(size: 20),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Expanded(
              child: Text(
                data.text,
                style: FsTypography.regularH11.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Text(
              data.dateText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 카드 틀 — 테두리 gray/200 · radius md · 안쪽 12. 고정 공지 · 이달의 멤버는 회색 바탕.
class _Card extends StatelessWidget {
  const _Card({required this.child, this.isFilled = false});

  final Widget child;
  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: isFilled ? FsColors.contentsMuted : null,
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: child,
    );
  }
}
