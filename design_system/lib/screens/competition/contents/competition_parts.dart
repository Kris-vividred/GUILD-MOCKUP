import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../assets.dart';
import '../../../theme/fs_tokens.dart';
import '../../explore/contents/club_detail_parts.dart' show InfoRowData;

/// 이름 + 훈장(award-12, 14) — 시안 '훈장 묶음' (581:8490 등).
class AwardName extends StatelessWidget {
  const AwardName({
    super.key,
    required this.name,
    required this.style,
    this.hasAward = true,
    this.maxWidth = 150,
  });

  final String name;
  final TextStyle style;
  final bool hasAward;

  /// 시안 이름 칸 최대 폭 — 넘치면 말줄임
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        if (hasAward) ...[
          const SizedBox(width: FsSpacing.gapContentsSm),
          SvgPicture.asset(FsAssets.award12, width: 14, height: 14),
        ],
      ],
    );
  }
}

/// 본문 소제목 줄 — 굵은 제목 · 옆 작은 글 · 오른쪽 작은 글 (시안 19:372 · 19:449).
class CompetitionSectionTitle extends StatelessWidget {
  const CompetitionSectionTitle({
    super.key,
    required this.titleText,
    this.subText,
    this.trailingText,
  });

  final String titleText;

  /// 제목 바로 옆 — '실시간'
  final String? subText;

  /// 오른쪽 끝 — '클럽 대회 포인트'
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    final caption = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    return Row(
      children: [
        Text(
          titleText,
          style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
        ),
        if (subText != null) ...[
          const SizedBox(width: FsSpacing.gapContentsLg),
          Text(subText!, style: caption),
        ],
        const Spacer(),
        if (trailingText != null) Text(trailingText!, style: caption),
      ],
    );
  }
}

/// 정보 카드 — 테두리 · 라벨 72 · 값 (시안 D2 19:368 · D5 19:642).
class CompetitionInfoCard extends StatelessWidget {
  const CompetitionInfoCard({
    super.key,
    required this.rowList,
    this.rowGap = FsSpacing.gapContentsLg,
  });

  final List<InfoRowData> rowList;

  /// 줄 사이 — D2 8 · D5 10
  final double rowGap;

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
            if (i > 0) SizedBox(height: rowGap),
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

/// 아래 고정 영역 — 흰 바탕 · 위 테두리 · 위 12 · 옆/아래 16 (시안 '하단 고정').
class CompetitionBottomBar extends StatelessWidget {
  const CompetitionBottomBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
      child: child,
    );
  }
}

/// 고르는 칩 — 높이 38 · 알약. 고르면 초록 테두리 · 초록 굵은 글자 (시안 117:6903).
class CompetitionChoiceChip extends StatelessWidget {
  const CompetitionChoiceChip({
    super.key,
    required this.text,
    this.isSelected = false,
    this.onTap,
  });

  final String text;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // 시안 칩 높이 38 (토큰 대기)
        height: 38,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
        ),
        decoration: BoxDecoration(
          color: FsColors.actionTertiary,
          border: Border.all(
            color: isSelected ? FsColors.actionPrimary : FsColors.borderPrimary,
            width: FsStroke.thin,
          ),
          borderRadius: BorderRadius.circular(FsRadius.full),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: isSelected
                  ? FsTypography.boldH6.copyWith(color: FsColors.actionPrimary)
                  : FsTypography.mediumH7L14.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 회색 안내 상자 — surface/secondary · 가운데 작은 글 (시안 117:6878).
class CompetitionGuideBox extends StatelessWidget {
  const CompetitionGuideBox({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingGlobal,
        vertical: FsSpacing.paddingContainerSm,
      ),
      color: FsColors.surfaceSecondary,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    );
  }
}
