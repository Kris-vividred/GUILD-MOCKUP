import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/button/fs_button.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/club_bottom_navigation.dart';
import '../common/contents/common_home_cards.dart';
import 'contents/explore_parts.dart';

/// A1 클럽 탐색에 보이는 값 (화면 뷰 약속).
class ExploreListViewData {
  const ExploreListViewData({
    required this.titleText,
    required this.segmentTextList,
    this.selectedSegmentIndex = 0,
    required this.searchPlaceholderText,
    required this.createClubText,
    required this.inviteCodeText,
    required this.membershipText,
    required this.storeTitleText,
    required this.storeSubText,
    required this.changeStoreText,
    required this.regionFilterText,
    required this.sortChipList,
    this.selectedSortIndex = 0,
    required this.storeSectionTitleText,
    required this.storeClubList,
    required this.popularSectionTitleText,
    required this.popularClubList,
    required this.tabTextList,
    this.navSelectedIndex = 0,
  });

  final String titleText;

  /// 목록 · 지도
  final List<String> segmentTextList;
  final int selectedSegmentIndex;

  final String searchPlaceholderText;
  final String createClubText;
  final String inviteCodeText;

  /// 소속 안내 배너
  final String membershipText;

  /// 기준 매장 카드
  final String storeTitleText;
  final String storeSubText;
  final String changeStoreText;

  /// 시·도 드롭다운
  final String regionFilterText;

  /// 활동 점수 순 · 최근 활동 순
  final List<String> sortChipList;
  final int selectedSortIndex;

  final String storeSectionTitleText;
  final List<ClubCardData> storeClubList;
  final String popularSectionTitleText;
  final List<ClubCardData> popularClubList;

  final List<String> tabTextList;
  final int navSelectedIndex;
}

/// A1 클럽 탐색 — 시안 25:8.
class ExploreListView extends StatelessWidget {
  const ExploreListView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onSegmentTap,
    this.onAlarmTap,
    this.onCreateClubTap,
    this.onInviteCodeTap,
    this.onChangeStoreTap,
    this.onRegionFilterTap,
    this.onSortTap,
    this.onStoreClubTap,
    this.onPopularClubTap,
    this.onNavTap,
    this.onNavBackTap,
  });

  final ExploreListViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onSegmentTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onCreateClubTap;
  final VoidCallback? onInviteCodeTap;

  /// 바꾸기 — A1-S 기준 매장 바꾸기 시트
  final VoidCallback? onChangeStoreTap;
  final VoidCallback? onRegionFilterTap;
  final ValueChanged<int>? onSortTap;
  final ValueChanged<int>? onStoreClubTap;
  final ValueChanged<int>? onPopularClubTap;
  final ValueChanged<int>? onNavTap;
  final VoidCallback? onNavBackTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      FsInputDefault(
        hasLabel: false,
        textPlaceholder: data.searchPlaceholderText,
        hasErase: false,
        hasFoot: false,
      ),
      Row(
        children: [
          Expanded(
            child: FsButton(
              size: FsButtonSize.sm,
              type: FsButtonType.line,
              btnText: data.createClubText,
              onTap: onCreateClubTap,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Expanded(
            child: FsButton(
              size: FsButtonSize.sm,
              type: FsButtonType.withIcon,
              color: FsButtonColor.white,
              btnText: data.inviteCodeText,
              iconSlot: SvgPicture.asset(
                FsAssets.calendar,
                width: 16,
                height: 16,
              ),
              onTap: onInviteCodeTap,
            ),
          ),
        ],
      ),
      _MembershipBanner(text: data.membershipText),
      _StoreCard(
        titleText: data.storeTitleText,
        subText: data.storeSubText,
        changeText: data.changeStoreText,
        onChangeTap: onChangeStoreTap,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 156,
            child: FsDropdownUnderline(
              placeholder: data.regionFilterText,
              onTap: onRegionFilterTap,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          Row(
            children: [
              for (var i = 0; i < data.sortChipList.length; i++) ...[
                if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
                FsFilter(
                  state: i == data.selectedSortIndex
                      ? FsFilterState.sel
                      : FsFilterState.nor,
                  chipsTextA: data.sortChipList[i],
                  hasChipsTextB: false,
                  hasSymbol: false,
                  onTap: onSortTap == null ? null : () => onSortTap!(i),
                ),
              ],
            ],
          ),
        ],
      ),
      SectionHeader(titleText: data.storeSectionTitleText),
      for (var i = 0; i < data.storeClubList.length; i++)
        ClubCard(
          data: data.storeClubList[i],
          onTap: onStoreClubTap == null ? null : () => onStoreClubTap!(i),
        ),
      SectionHeader(titleText: data.popularSectionTitleText),
      for (var i = 0; i < data.popularClubList.length; i++)
        ClubCard(
          data: data.popularClubList[i],
          onTap: onPopularClubTap == null ? null : () => onPopularClubTap!(i),
        ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          ExploreHeader(
            titleText: data.titleText,
            segmentTextList: data.segmentTextList,
            selectedSegmentIndex: data.selectedSegmentIndex,
            hasAlarm: true,
            onBackTap: onBackTap,
            onSegmentTap: onSegmentTap,
            onAlarmTap: onAlarmTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) const SizedBox(height: FsSpacing.gapContents2xl),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
          ClubBottomNavigation(
            tabTextList: data.tabTextList,
            selectedIndex: data.navSelectedIndex,
            onTabTap: onNavTap,
            onBackTap: onNavBackTap,
          ),
        ],
      ),
    );
  }
}

/// 소속 안내 배너 — 시안 25:29.
class _MembershipBanner extends StatelessWidget {
  const _MembershipBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.lg),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Center(
              child: SvgPicture.asset(
                FsAssets.userMaleThin,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  FsColors.contentsPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Expanded(
            child: Text(
              text,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 기준 매장 카드 — 시안 25:33.
class _StoreCard extends StatelessWidget {
  const _StoreCard({
    required this.titleText,
    required this.subText,
    required this.changeText,
    this.onChangeTap,
  });

  final String titleText;
  final String subText;
  final String changeText;
  final VoidCallback? onChangeTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(FsRadius.lg),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: FsColors.surfacePrimary,
              borderRadius: BorderRadius.circular(FsRadius.md),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              FsAssets.shop3,
              width: 19,
              height: 19,
              colorFilter: const ColorFilter.mode(
                FsColors.contentsPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titleText,
                  style: FsTypography.boldH6.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsXs),
                Text(
                  subText,
                  style: FsTypography.regularC3L13.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          GestureDetector(
            onTap: onChangeTap,
            child: Text(
              changeText,
              style: FsTypography.boldH12.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
