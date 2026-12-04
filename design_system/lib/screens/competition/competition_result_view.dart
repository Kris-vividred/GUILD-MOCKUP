import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/chips/fs_chips.dart';
import '../../theme/fs_tokens.dart';
import 'contents/competition_parts.dart';

/// 시상 한 줄 — '메달리스트' · '주말골퍼 · 73타'.
class CompetitionAwardData {
  const CompetitionAwardData({
    required this.titleText,
    required this.winnerText,
  });

  final String titleText;
  final String winnerText;
}

/// 최종 순위 한 줄.
class FinalRankRowData {
  const FinalRankRowData({
    required this.rankText,
    required this.name,
    this.hasAward = true,
    required this.scoreText,
    required this.pointText,
    this.isTopRank = false,
    this.isMine = false,
  });

  final String rankText;
  final String name;
  final bool hasAward;

  /// '73타'
  final String scoreText;

  /// 클럽 대회 포인트 — 데모는 '–'
  final String pointText;

  /// 1~3위 — 순위를 회색 원으로
  final bool isTopRank;

  /// 내 줄 — 회색 바탕 · 이름 굵게
  final bool isMine;
}

/// D3 대회 결과에 보이는 값 (화면 뷰 약속).
class CompetitionResultViewData {
  const CompetitionResultViewData({
    required this.titleText,
    this.isStaff = false,
    required this.confirmBadgeText,
    required this.finisherText,
    required this.awardTitleText,
    required this.awardList,
    required this.rankTitleText,
    required this.rankTrailingText,
    required this.rankList,
  });

  /// 앱바 — 대회 이름
  final String titleText;

  /// 운영진 이상 — 앱바에 결과 내려받기(CSV) 아이콘
  final bool isStaff;

  /// '11/11 결과 확정'
  final String confirmBadgeText;

  /// '완주 6명'
  final String finisherText;

  /// '시상'
  final String awardTitleText;
  final List<CompetitionAwardData> awardList;

  /// '최종 순위'
  final String rankTitleText;

  /// '클럽 대회 포인트'
  final String rankTrailingText;
  final List<FinalRankRowData> rankList;
}

/// D3 대회 결과 — 시안 Wireframe 19:486.
class CompetitionResultView extends StatelessWidget {
  const CompetitionResultView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onDownloadTap,
    this.onShareTap,
    this.onRowTap,
  });

  final CompetitionResultViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onDownloadTap;
  final VoidCallback? onShareTap;
  final ValueChanged<int>? onRowTap;

  @override
  Widget build(BuildContext context) {
    final body = FsTypography.regularH8.copyWith(
      color: FsColors.contentsPrimary,
    );
    final bold = FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary);
    final children = <Widget>[
      Row(
        children: [
          FsBadge(text: data.confirmBadgeText),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Text(data.finisherText, style: body),
        ],
      ),
      CompetitionSectionTitle(titleText: data.awardTitleText),
      Column(
        children: [
          for (final award in data.awardList)
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: FsSpacing.paddingContents2xs,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: Center(
                      child: SvgPicture.asset(
                        FsAssets.trophy3,
                        width: 22,
                        height: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: FsSpacing.gapContentsXl),
                  Expanded(child: Text(award.titleText, style: body)),
                  Text(award.winnerText, style: bold),
                ],
              ),
            ),
        ],
      ),
      CompetitionSectionTitle(
        titleText: data.rankTitleText,
        trailingText: data.rankTrailingText,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < data.rankList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsXs),
            GestureDetector(
              onTap: onRowTap == null ? null : () => onRowTap!(i),
              behavior: HitTestBehavior.opaque,
              child: _FinalRankRow(data: data.rankList[i]),
            ),
          ],
        ],
      ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            titleText: data.titleText,
            hasIconRight1st: data.isStaff,
            iconRight1st: FsAssets.downloadThin,
            iconRight2nd: FsAssets.appbarShare,
            onIconLeft: onBackTap,
            onIconRight1st: onDownloadTap,
            onIconRight2nd: onShareTap,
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

/// 최종 순위 줄 — 순위 24 · 이름+훈장 · 타수 · 포인트 84 (시안 19:455).
class _FinalRankRow extends StatelessWidget {
  const _FinalRankRow({required this.data});

  final FinalRankRowData data;

  @override
  Widget build(BuildContext context) {
    final bold = FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary);
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsXs),
      decoration: BoxDecoration(
        color: data.isMine ? FsColors.contentsMuted : null,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: data.isTopRank
                ? Container(
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: FsColors.contentsMuted,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      data.rankText,
                      style: FsTypography.regularC3L13.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  )
                : Center(
                    child: Text(
                      data.rankText,
                      textAlign: TextAlign.center,
                      style: bold,
                    ),
                  ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: AwardName(
                name: data.name,
                hasAward: data.hasAward,
                style: data.isMine
                    ? bold
                    : FsTypography.regularH8.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Text(data.scoreText, style: bold),
          const SizedBox(width: FsSpacing.gapContentsXl),
          SizedBox(
            width: 84,
            child: Text(
              data.pointText,
              textAlign: TextAlign.right,
              style: FsTypography.regularH8.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
