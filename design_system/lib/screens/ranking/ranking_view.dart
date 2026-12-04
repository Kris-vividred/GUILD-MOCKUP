import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/indicator/fs_indicator.dart';
import '../../components/tab/fs_tab.dart';
import '../../components/toggle/fs_toggle.dart';
import '../../theme/fs_tokens.dart';
import '../common/common_home_view.dart';
import '../common/contents/common_home_cards.dart';
import '../view_state.dart';
import 'contents/ranking_parts.dart';

/// 연간 — 예상 포인트 포함 토글 카드 (시안 19:1291).
class ProjectionToggleData {
  const ProjectionToggleData({
    required this.descriptionText,
    required this.titleText,
    this.isOn = false,
  });

  final String descriptionText;
  final String titleText;
  final bool isOn;
}

/// 우리 클럽 순위 카드 (시안 19:1129).
class MyClubSummaryData {
  const MyClubSummaryData({
    required this.titleText,
    required this.subText,
    required this.leadText,
    required this.contributionText,
    required this.rowList,
  });

  final String titleText;
  final String subText;

  /// 예: '2위 부산 이글당과 41.5점 차로 앞서 있어요'
  final String leadText;

  /// 예: '우리 클럽 141.5점 중 내가 12점(9%)을 모았어요'
  final String contributionText;
  final List<RankRowData> rowList;
}

/// H2 랭킹에 보이는 값 (화면 뷰 약속).
class RankingViewData {
  const RankingViewData({
    required this.titleText,
    required this.tabTextList,
    this.selectedTabIndex = 0,
    this.periodChipList = const [],
    this.selectedPeriodIndex = 0,
    this.monthChipList = const [],
    this.selectedMonthIndex = 0,
    required this.infoText,
    required this.criteriaText,
    this.projection,
    this.podiumList = const [],
    this.podiumIndex = 0,
    this.podiumCount = 0,
    this.myClubSummary,
    this.updateTitleText,
    this.updateList = const [],
    this.rankTitleText,
    this.rankList = const [],
    this.noteText,
    required this.myClubBarTitleText,
    this.myClubBarRow,
    this.joinPromptText,
    this.exploreText,
    this.emptyTitleText = '',
    this.emptyDescriptionText = '',
  });

  final String titleText;

  /// 전국 · 내 지역 · 지역 1위
  final List<String> tabTextList;
  final int selectedTabIndex;

  /// 월간 · 연간 (내 지역은 비움)
  final List<String> periodChipList;
  final int selectedPeriodIndex;

  /// 이번 달 · 지난달 / 2026년
  final List<String> monthChipList;
  final int selectedMonthIndex;

  final String infoText;
  final String criteriaText;

  /// 연간에만
  final ProjectionToggleData? projection;

  /// 시상대 — 비면 그리지 않음 (연간 · 내 지역)
  final List<PodiumData> podiumList;
  final int podiumIndex;
  final int podiumCount;

  final MyClubSummaryData? myClubSummary;

  final String? updateTitleText;
  final List<String> updateList;

  final String? rankTitleText;
  final List<RankRowData> rankList;

  final String? noteText;

  /// 우리 클럽 고정 바
  final String myClubBarTitleText;

  /// 소속 클럽 행 — null 이면 가입 안내([joinPromptText] · [exploreText])
  final RankRowData? myClubBarRow;
  final String? joinPromptText;
  final String? exploreText;

  /// 내 지역 준비 중 (ViewState.empty)
  final String emptyTitleText;
  final String emptyDescriptionText;
}

/// H2 랭킹 — 시안 19:1073 (전국 월간) · 19:1267 (전국 연간) ·
/// 19:1366 (내 지역 준비 중, ViewState.empty) · 19:1409 (내 지역 순위).
class RankingView extends StatelessWidget {
  const RankingView({
    super.key,
    required this.data,
    this.viewState = ViewState.loaded,
    this.onBackTap,
    this.onAlarmTap,
    this.onTabTap,
    this.onPeriodTap,
    this.onMonthTap,
    this.onCriteriaTap,
    this.onProjectionChanged,
    this.onPodiumTap,
    this.onClubTap,
    this.onMyClubTap,
    this.onExploreTap,
  });

  final RankingViewData data;
  final ViewState viewState;
  final VoidCallback? onBackTap;
  final VoidCallback? onAlarmTap;
  final ValueChanged<int>? onTabTap;
  final ValueChanged<int>? onPeriodTap;
  final ValueChanged<int>? onMonthTap;

  /// 점수 기준 — H2-D 다이얼로그를 연다
  final VoidCallback? onCriteriaTap;
  final ValueChanged<bool>? onProjectionChanged;
  final ValueChanged<int>? onPodiumTap;

  /// 전체 순위 행
  final ValueChanged<int>? onClubTap;

  /// 고정 바 · 우리 클럽 카드 행
  final VoidCallback? onMyClubTap;
  final VoidCallback? onExploreTap;

  @override
  Widget build(BuildContext context) {
    final header = <Widget>[
      FsTabCombination(
        type: FsTabCombinationType.normal,
        tabs: data.tabTextList,
        selectedIndex: data.selectedTabIndex,
        onChange: onTabTap,
      ),
      RankingChipRow(
        firstChipList: data.periodChipList,
        firstSelectedIndex: data.selectedPeriodIndex,
        secondChipList: data.monthChipList,
        secondSelectedIndex: data.selectedMonthIndex,
        onFirstTap: onPeriodTap,
        onSecondTap: onMonthTap,
      ),
      _InfoRow(
        infoText: data.infoText,
        criteriaText: data.criteriaText,
        onCriteriaTap: onCriteriaTap,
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
          if (viewState == ViewState.empty)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ..._gapped(header),
                    const SizedBox(height: FsSpacing.gapContents2xl),
                    Expanded(
                      child: _Empty(
                        titleText: data.emptyTitleText,
                        descriptionText: data.emptyDescriptionText,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _gapped([...header, ..._body()]),
                ),
              ),
            ),
            _MyClubBar(
              titleText: data.myClubBarTitleText,
              row: data.myClubBarRow,
              joinPromptText: data.joinPromptText,
              exploreText: data.exploreText,
              onMyClubTap: onMyClubTap,
              onExploreTap: onExploreTap,
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _body() {
    final summary = data.myClubSummary;
    final projection = data.projection;
    return [
      if (projection != null)
        _ProjectionCard(data: projection, onChanged: onProjectionChanged),
      if (data.podiumList.isNotEmpty)
        Column(
          children: [
            _Podium(podiumList: data.podiumList, onPodiumTap: onPodiumTap),
            if (data.podiumCount >= 2)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  0,
                  FsSpacing.paddingContentsSm,
                  0,
                  FsSpacing.paddingContentsXl,
                ),
                child: FsIndicator(
                  count: data.podiumCount,
                  index: data.podiumIndex,
                ),
              ),
          ],
        ),
      if (summary != null)
        _MyClubSummaryCard(data: summary, onTap: onMyClubTap),
      if (data.updateTitleText != null) ...[
        SectionHeader(titleText: data.updateTitleText!),
        _UpdateRows(updateList: data.updateList),
      ],
      if (data.rankTitleText != null)
        SectionHeader(titleText: data.rankTitleText!),
      if (data.rankList.isNotEmpty)
        Column(
          children: [
            for (var i = 0; i < data.rankList.length; i++)
              RankRow(
                data: data.rankList[i],
                onTap: onClubTap == null ? null : () => onClubTap!(i),
              ),
          ],
        ),
      if (data.noteText != null)
        Text(
          data.noteText!,
          style: FsTypography.regularC3L13.copyWith(
            color: FsColors.contentsSecondary,
          ),
        ),
    ];
  }
}

/// 본문 사이 간격 gap/contents/2xl.
List<Widget> _gapped(List<Widget> children) => [
  for (var i = 0; i < children.length; i++) ...[
    if (i > 0) const SizedBox(height: FsSpacing.gapContents2xl),
    children[i],
  ],
];

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.infoText,
    required this.criteriaText,
    this.onCriteriaTap,
  });

  final String infoText;
  final String criteriaText;
  final VoidCallback? onCriteriaTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            infoText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ),
        const SizedBox(width: FsSpacing.gapContentsLg),
        GestureDetector(
          onTap: onCriteriaTap,
          child: Text(
            criteriaText,
            style: FsTypography.boldH12.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProjectionCard extends StatelessWidget {
  const _ProjectionCard({required this.data, this.onChanged});

  final ProjectionToggleData data;
  final ValueChanged<bool>? onChanged;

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.descriptionText,
                  style: FsTypography.mediumC1.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsXs),
                Text(
                  data.titleText,
                  style: FsTypography.boldH6.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContents2xl),
          FsToggleDefault(
            state: data.isOn ? FsToggleOnOff.on : FsToggleOnOff.off,
            onChange: onChanged == null
                ? null
                : (v) => onChanged!(v == FsToggleOnOff.on),
          ),
        ],
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  const _Podium({required this.podiumList, this.onPodiumTap});

  final List<PodiumData> podiumList;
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
            for (var i = 0; i < podiumList.length; i++) ...[
              if (i > 0) const SizedBox(width: FsSpacing.gapContentsMd),
              PodiumCard(
                data: podiumList[i],
                onTap: onPodiumTap == null ? null : () => onPodiumTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MyClubSummaryCard extends StatelessWidget {
  const _MyClubSummaryCard({required this.data, this.onTap});

  final MyClubSummaryData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      Row(
        children: [
          Text(
            data.titleText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsMd),
          Expanded(
            child: Text(
              data.subText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
        ],
      ),
      Text(
        data.leadText,
        style: FsTypography.boldH12.copyWith(color: FsColors.contentsPrimary),
      ),
      Text(
        data.contributionText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      for (final row in data.rowList)
        RankRow(data: row, onTap: row.isHighlighted ? onTap : null),
    ];
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsMd),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// 갱신 소식 — 시안 19:1177 (밑줄 행, 바탕 없음).
class _UpdateRows extends StatelessWidget {
  const _UpdateRows({required this.updateList});

  final List<String> updateList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final text in updateList)
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: FsSpacing.paddingContentsSm,
            ),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: FsColors.borderSecondary,
                  width: FsStroke.default_,
                ),
              ),
            ),
            child: Text(
              text,
              style: FsTypography.regularH11.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
      ],
    );
  }
}

/// 우리 클럽 고정 바 — 시안 19:1238 · 19:1409 (미가입).
class _MyClubBar extends StatelessWidget {
  const _MyClubBar({
    required this.titleText,
    this.row,
    this.joinPromptText,
    this.exploreText,
    this.onMyClubTap,
    this.onExploreTap,
  });

  final String titleText;
  final RankRowData? row;
  final String? joinPromptText;
  final String? exploreText;
  final VoidCallback? onMyClubTap;
  final VoidCallback? onExploreTap;

  @override
  Widget build(BuildContext context) {
    final r = row;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        FsSpacing.paddingContentsXl,
        0,
        FsSpacing.paddingContentsXl,
        FsSpacing.paddingContentsXl,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsXl,
          vertical: FsSpacing.paddingContentsMd,
        ),
        decoration: const BoxDecoration(
          color: FsColors.backgroundPrimary,
          border: Border(
            top: BorderSide(
              color: FsColors.borderSecondary,
              width: FsStroke.default_,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              titleText,
              style: FsTypography.boldC2L13.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsLg),
            if (r != null)
              RankRow(data: r, onTap: onMyClubTap)
            else
              Row(
                children: [
                  Expanded(
                    child: Text(
                      joinPromptText ?? '',
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ),
                  if (exploreText != null)
                    GestureDetector(
                      onTap: onExploreTap,
                      child: Text(
                        exploreText!,
                        style: FsTypography.boldH12.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// 내 지역 준비 중 — 시안 19:1387.
class _Empty extends StatelessWidget {
  const _Empty({required this.titleText, required this.descriptionText});

  final String titleText;
  final String descriptionText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsXl,
        vertical: FsSpacing.paddingContainerLastBottom,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: SvgPicture.asset(
                FsAssets.clockThin,
                width: 28,
                height: 28,
                colorFilter: const ColorFilter.mode(
                  FsColors.contentsPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          Text(
            titleText,
            textAlign: TextAlign.center,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          Text(
            descriptionText,
            textAlign: TextAlign.center,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
