import 'package:flutter/material.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/chips/fs_chips.dart';
import '../../theme/fs_tokens.dart';
import '../explore/contents/club_detail_parts.dart' show InfoRowData;
import 'contents/competition_parts.dart';

/// 리더보드 한 줄.
class LeaderboardRowData {
  const LeaderboardRowData({
    required this.rankText,
    required this.name,
    this.hasAward = true,
    required this.playCountText,
    required this.scoreText,
    this.isMine = false,
  });

  final String rankText;
  final String name;

  /// 이름 옆 훈장
  final bool hasAward;

  /// '3회'
  final String playCountText;

  /// '65타'
  final String scoreText;

  /// 내 줄 — 회색 바탕
  final bool isMine;
}

/// D2 대회 상세에 보이는 값 (화면 뷰 약속).
class CompetitionDetailViewData {
  const CompetitionDetailViewData({
    required this.titleText,
    required this.badgeTextList,
    required this.infoRowList,
    required this.leaderboardTitleText,
    required this.leaderboardSubText,
    required this.leaderboardList,
    required this.noticeText,
    required this.myRankTitleText,
    this.myRank,
  });

  /// 앱바 — 대회 이름
  final String titleText;

  /// 첫 배지는 진하게(grey900), 나머지는 연하게 — '진행 중 · D-18' · '스트로크' · '아지트'
  final List<String> badgeTextList;

  /// 기간 · 코스 · 참가 횟수 · 매장 · 환경 · 시상 · 개설자
  final List<InfoRowData> infoRowList;

  /// '리더보드'
  final String leaderboardTitleText;

  /// '실시간'
  final String leaderboardSubText;
  final List<LeaderboardRowData> leaderboardList;

  /// '멤버 라운드만 집계해요. …'
  final String noticeText;

  /// 아래 고정 — '내 순위 · 1회 더 칠 수 있어요'
  final String myRankTitleText;

  /// 아래 고정 내 줄 — 참가 전이면 null (아래 고정 없음)
  final LeaderboardRowData? myRank;
}

/// D2 대회 상세 — 시안 Wireframe 19:408.
class CompetitionDetailView extends StatelessWidget {
  const CompetitionDetailView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onShareTap,
    this.onMenuTap,
    this.onRowTap,
  });

  final CompetitionDetailViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onMenuTap;
  final ValueChanged<int>? onRowTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      Wrap(
        spacing: FsSpacing.gapContentsMd,
        runSpacing: FsSpacing.gapContentsMd,
        children: [
          for (var i = 0; i < data.badgeTextList.length; i++)
            FsBadge(
              color: i == 0 ? FsBadgeColor.grey900 : FsBadgeColor.grey300,
              text: data.badgeTextList[i],
            ),
        ],
      ),
      _InfoCard(rowList: data.infoRowList),
      CompetitionSectionTitle(
        titleText: data.leaderboardTitleText,
        subText: data.leaderboardSubText,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < data.leaderboardList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsXs),
            GestureDetector(
              onTap: onRowTap == null ? null : () => onRowTap!(i),
              behavior: HitTestBehavior.opaque,
              child: LeaderboardRow(data: data.leaderboardList[i]),
            ),
          ],
        ],
      ),
      Text(
        data.noticeText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    ];

    final myRank = data.myRank;
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            titleText: data.titleText,
            iconRight1st: FsAssets.appbarShare,
            iconRight2nd: FsAssets.appbarList,
            onIconLeft: onBackTap,
            onIconRight1st: onShareTap,
            onIconRight2nd: onMenuTap,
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
          if (myRank != null)
            Container(
              padding: const EdgeInsets.fromLTRB(
                FsSpacing.paddingContentsXl,
                FsSpacing.paddingContentsMd,
                FsSpacing.paddingContentsXl,
                FsSpacing.paddingContentsXl,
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
                    data.myRankTitleText,
                    style: FsTypography.boldC0L12.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsLg),
                  LeaderboardRow(data: myRank),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// 리더보드 줄 — 순위 28 · 이름+훈장 · 횟수 · 타수 (시안 581:8476).
class LeaderboardRow extends StatelessWidget {
  const LeaderboardRow({super.key, required this.data});

  final LeaderboardRowData data;

  @override
  Widget build(BuildContext context) {
    final record = FsTypography.regularH8.copyWith(
      color: FsColors.contentsPrimary,
    );
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: FsSpacing.paddingContents3xs,
      ),
      decoration: data.isMine
          ? BoxDecoration(
              color: FsColors.contentsMuted,
              borderRadius: BorderRadius.circular(FsRadius.md),
            )
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              data.rankText,
              textAlign: TextAlign.center,
              style: FsTypography.regularH5.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsSm),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: AwardName(
                name: data.name,
                hasAward: data.hasAward,
                style: FsTypography.boldH4.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Text(data.playCountText, style: record),
          const SizedBox(width: FsSpacing.gapContentsSm),
          Text(data.scoreText, style: record),
        ],
      ),
    );
  }
}

/// 대회 정보 카드 — 라벨 72 · 값 (시안 19:368).
class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.rowList});

  final List<InfoRowData> rowList;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < rowList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsLg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  child: Text(
                    rowList[i].labelText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContents2xl),
                Expanded(
                  child: Text(
                    rowList[i].valueText,
                    style: FsTypography.regularH8.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
