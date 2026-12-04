import 'package:flutter/material.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/tab/fs_tab.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';
import 'contents/ranking_parts.dart';

/// 지역 타일 상태.
enum RegionTileState {
  /// 클럽 5개 미만 — 회색 점선
  pending,

  /// 지역 1위 있음 — 회색 바탕 · 엠블럼 · 'n개월째'
  leader,

  /// 내 지역 — 굵은 테두리
  mine,
}

/// 타일 지도 한 칸 — 5열 격자의 [row] 줄 [col] 칸 (0부터).
class RegionTileData {
  const RegionTileData({
    required this.nameText,
    required this.row,
    required this.col,
    this.state = RegionTileState.pending,
    this.monthsText,
  });

  final String nameText;
  final int row;
  final int col;
  final RegionTileState state;

  /// leader 만 — '2개월째'
  final String? monthsText;
}

/// 내 지역 카드 (시안 19:1581).
class MyRegionCardData {
  const MyRegionCardData({
    required this.regionText,
    this.badgeTextList = const [],
    required this.descriptionText,
    required this.valueText,
  });

  final String regionText;

  /// 첫 배지 회색(준비 중) · 나머지 검정(내 지역)
  final List<String> badgeTextList;
  final String descriptionText;
  final String valueText;
}

/// 지역 1위 클럽 카드 (시안 19:1592).
class RegionTopClubData {
  const RegionTopClubData({
    required this.clubName,
    required this.regionText,
    required this.subText,
    required this.scoreText,
  });

  final String clubName;
  final String regionText;
  final String subText;
  final String scoreText;
}

/// C3-1 지역 1위 모음에 보이는 값 (화면 뷰 약속).
class RegionTopViewData {
  const RegionTopViewData({
    required this.titleText,
    required this.tabTextList,
    this.selectedTabIndex = 2,
    required this.periodChipList,
    this.selectedPeriodIndex = 0,
    required this.infoTitleText,
    required this.infoSubText,
    required this.regionTileList,
    this.tileRowCount = 7,
    required this.tileNoteText,
    this.myRegionCard,
    required this.topList,
    required this.pendingTitleText,
    required this.pendingDescriptionText,
    required this.expandText,
  });

  final String titleText;
  final List<String> tabTextList;
  final int selectedTabIndex;

  /// 이번 달 · 지난달 · 올해
  final List<String> periodChipList;
  final int selectedPeriodIndex;

  final String infoTitleText;
  final String infoSubText;

  final List<RegionTileData> regionTileList;
  final int tileRowCount;
  final String tileNoteText;

  final MyRegionCardData? myRegionCard;
  final List<RegionTopClubData> topList;

  final String pendingTitleText;
  final String pendingDescriptionText;
  final String expandText;
}

/// C3-1 지역 1위 모음 — 시안 19:1494.
class RegionTopView extends StatelessWidget {
  const RegionTopView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onAlarmTap,
    this.onTabTap,
    this.onPeriodTap,
    this.onRegionTap,
    this.onMyRegionTap,
    this.onClubTap,
    this.onExpandTap,
  });

  final RegionTopViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onAlarmTap;
  final ValueChanged<int>? onTabTap;
  final ValueChanged<int>? onPeriodTap;

  /// 타일 — regionTileList 순번
  final ValueChanged<int>? onRegionTap;
  final VoidCallback? onMyRegionTap;
  final ValueChanged<int>? onClubTap;
  final VoidCallback? onExpandTap;

  @override
  Widget build(BuildContext context) {
    final my = data.myRegionCard;
    final children = <Widget>[
      FsTabCombination(
        type: FsTabCombinationType.normal,
        tabs: data.tabTextList,
        selectedIndex: data.selectedTabIndex,
        onChange: onTabTap,
      ),
      RankingChipRow(
        firstChipList: data.periodChipList,
        firstSelectedIndex: data.selectedPeriodIndex,
        onFirstTap: onPeriodTap,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.infoTitleText,
            style: FsTypography.boldC0L12.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXs),
          Text(
            data.infoSubText,
            style: FsTypography.regularC3L13.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
      _TileMap(
        tileList: data.regionTileList,
        rowCount: data.tileRowCount,
        onTap: onRegionTap,
      ),
      Text(
        data.tileNoteText,
        style: FsTypography.regularC3L13.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      if (my != null) _MyRegionCard(data: my, onTap: onMyRegionTap),
      for (var i = 0; i < data.topList.length; i++)
        _TopClubCard(
          data: data.topList[i],
          onTap: onClubTap == null ? null : () => onClubTap!(i),
        ),
      _PendingRow(
        titleText: data.pendingTitleText,
        descriptionText: data.pendingDescriptionText,
        expandText: data.expandText,
        onTap: onExpandTap,
      ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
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
        ],
      ),
    );
  }
}

/// 타일 지도 — 5열 격자 (시안 19:1518). 시안 타일 62 × 52 는 375 폭 기준이라
/// 360 에서는 폭을 나눠 쓰고 높이 52 만 지킨다.
class _TileMap extends StatelessWidget {
  const _TileMap({required this.tileList, required this.rowCount, this.onTap});

  final List<RegionTileData> tileList;
  final int rowCount;
  final ValueChanged<int>? onTap;

  static const _cols = 5;
  // 시안 타일 높이 52 — Size 토큰 없음 (토큰 대기)
  static const _tileHeight = 52.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < rowCount; r++) ...[
          if (r > 0) const SizedBox(height: FsSpacing.gapContentsMd),
          Row(
            children: [
              for (var c = 0; c < _cols; c++) ...[
                if (c > 0) const SizedBox(width: FsSpacing.gapContentsMd),
                Expanded(child: _cell(r, c)),
              ],
            ],
          ),
        ],
      ],
    );
  }

  Widget _cell(int r, int c) {
    final i = tileList.indexWhere((t) => t.row == r && t.col == c);
    if (i < 0) return const SizedBox(height: _tileHeight);
    return GestureDetector(
      onTap: onTap == null ? null : () => onTap!(i),
      child: _Tile(data: tileList[i], height: _tileHeight),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.data, required this.height});

  final RegionTileData data;
  final double height;

  @override
  Widget build(BuildContext context) {
    final name = Text(
      data.nameText,
      style:
          (data.state == RegionTileState.leader
                  ? FsTypography.boldC2L13
                  : FsTypography.regularC3L13)
              .copyWith(color: FsColors.contentsPrimary),
    );
    switch (data.state) {
      case RegionTileState.pending:
        return DashedBox(
          height: height,
          color: FsColors.surfaceSecondary,
          borderColor: FsColors.borderSecondary,
          child: name,
        );
      case RegionTileState.mine:
        return Container(
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: FsColors.surfaceSecondary,
            border: Border.all(
              // 내 지역 테두리 gray/800 — Semantic 없음 (토큰 대기)
              color: FsRawColors.grey800,
              width: FsStroke.thick,
            ),
            borderRadius: BorderRadius.circular(FsRadius.md),
          ),
          child: name,
        );
      case RegionTileState.leader:
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: FsColors.borderSecondary,
            border: Border.all(
              // 1위 타일 테두리 gray/400 — Semantic 없음 (토큰 대기)
              color: FsRawColors.grey400,
              width: FsStroke.default_,
            ),
            borderRadius: BorderRadius.circular(FsRadius.md),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: FsColors.surfacePrimary,
                  borderRadius: BorderRadius.circular(FsRadius.sm),
                ),
              ),
              name,
              if (data.monthsText != null)
                Text(
                  data.monthsText!,
                  style: FsTypography.regularC3L13.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
            ],
          ),
        );
    }
  }
}

class _MyRegionCard extends StatelessWidget {
  const _MyRegionCard({required this.data, this.onTap});

  final MyRegionCardData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
        decoration: BoxDecoration(
          // primary-green/50 · contents/brand-muted — Semantic 없음 (토큰 대기)
          color: FsRawColors.green50,
          border: Border.all(
            color: FsColors.actionPrimaryDisabled,
            width: FsStroke.thick,
          ),
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: Row(
          children: [
            const DashedBox(
              width: 36,
              height: 36,
              color: FsColors.surfacePrimary,
              borderColor: FsRawColors.grey400,
            ),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        data.regionText,
                        style: FsTypography.boldH6.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                      for (var i = 0; i < data.badgeTextList.length; i++) ...[
                        const SizedBox(width: FsSpacing.gapContentsMd),
                        FsBadge(
                          text: data.badgeTextList[i],
                          color: i == 0
                              ? FsBadgeColor.grey300
                              : FsBadgeColor.grey900,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: FsSpacing.gapContentsSm),
                  Text(
                    data.descriptionText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Text(
              data.valueText,
              style: FsTypography.regularH8.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopClubCard extends StatelessWidget {
  const _TopClubCard({required this.data, this.onTap});

  final RegionTopClubData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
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
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: Row(
          children: [
            const EmblemPlaceholder(size: 36),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          data.clubName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: FsTypography.boldH12.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: FsSpacing.gapContentsMd),
                      FsBadge(text: data.regionText),
                    ],
                  ),
                  const SizedBox(height: FsSpacing.gapContentsSm),
                  Text(
                    data.subText,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Text(
              data.scoreText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingRow extends StatelessWidget {
  const _PendingRow({
    required this.titleText,
    required this.descriptionText,
    required this.expandText,
    this.onTap,
  });

  final String titleText;
  final String descriptionText;
  final String expandText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContentsSm,
        ),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: FsColors.borderSecondary,
              width: FsStroke.default_,
            ),
          ),
        ),
        child: Row(
          children: [
            Text(
              titleText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsMd),
            Expanded(
              child: Text(
                descriptionText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FsTypography.mediumC1.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Text(
              expandText,
              style: FsTypography.boldH12.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
