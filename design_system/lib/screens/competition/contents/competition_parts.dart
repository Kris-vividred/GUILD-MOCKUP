import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../assets.dart';
import '../../../theme/fs_tokens.dart';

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
