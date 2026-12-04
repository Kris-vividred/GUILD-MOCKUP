import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../assets.dart';
import '../../../components/button/fs_button.dart';
import '../../../components/chips/fs_chips.dart';
import '../../../components/divider/fs_divider.dart';
import '../../../theme/fs_tokens.dart';
import '../common_home_view.dart';

/// 카드 공통 틀 — 시안 '대표 클럽 카드' · '지역 1위 카드' · '대회 카드'
/// (radius/lg · padding/contents/md · border gray/200).
class _CardBox extends StatelessWidget {
  const _CardBox({required this.child, this.filled = false, this.onTap});

  final Widget child;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
        decoration: BoxDecoration(
          color: filled ? FsColors.surfaceSecondary : FsColors.surfacePrimary,
          border: Border.all(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: child,
      ),
    );
  }
}

/// 엠블럼 자리 표시 — 시안 '엠블럼' (실제 엠블럼은 데이터로 바꿀 자리).
class EmblemPlaceholder extends StatelessWidget {
  const EmblemPlaceholder({super.key, this.size = 40});

  /// 시안 48 (대표 · 1위) · 40 (나머지)
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: FsColors.contentsMuted,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      alignment: Alignment.center,
      child: Text(
        '엠블럼',
        style: FsTypography.regularC3L13.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    );
  }
}

/// 섹션 머리 — 제목 · 보조 글자 · 오른쪽 글자 버튼.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.titleText,
    this.subText,
    this.actionText,
    this.onActionTap,
  });

  final String titleText;
  final String? subText;
  final String? actionText;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          titleText,
          style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
        ),
        const SizedBox(width: FsSpacing.gapContentsMd),
        Expanded(
          child: Text(
            subText ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionText!,
              style: FsTypography.boldH12.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
      ],
    );
  }
}

/// 대표 클럽 카드 — 시안 18:2041.
class PrimaryClubCard extends StatelessWidget {
  const PrimaryClubCard({super.key, required this.club, this.onTap});

  final PrimaryClubData club;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _CardBox(
      filled: true,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const EmblemPlaceholder(size: 48),
              const SizedBox(width: FsSpacing.gapContentsXl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            club.clubName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FsTypography.boldH6.copyWith(
                              color: FsColors.contentsPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: FsSpacing.gapContentsMd),
                        FsBadge(text: club.primaryBadgeText),
                      ],
                    ),
                    const SizedBox(height: FsSpacing.gapContentsSm),
                    Text(
                      club.summaryText,
                      style: FsTypography.regularH11.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '>',
                style: FsTypography.regularH8.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          const FsDivider(type: FsDividerType.thin),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: FsColors.contentsMuted,
                  borderRadius: BorderRadius.circular(FsRadius.sm),
                ),
              ),
              const SizedBox(width: FsSpacing.gapContentsMd),
              Expanded(
                child: Text(
                  club.noticeText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: club.hasNewNotice
                      ? FsTypography.boldC0L12.copyWith(
                          color: FsColors.contentsPrimary,
                        )
                      : FsTypography.mediumC1.copyWith(
                          color: FsColors.contentsSecondary,
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 소속 없음 — 클럽 시작하기 카드 (시안 18:2137).
class StartClubCard extends StatelessWidget {
  const StartClubCard({
    super.key,
    required this.titleText,
    required this.descriptionText,
    required this.startClubText,
    required this.inviteCodeText,
    this.recommendClub,
    this.onStartClubTap,
    this.onInviteCodeTap,
    this.onRecommendClubTap,
  });

  final String titleText;
  final String descriptionText;
  final String startClubText;
  final String inviteCodeText;
  final RecommendClubData? recommendClub;
  final VoidCallback? onStartClubTap;
  final VoidCallback? onInviteCodeTap;
  final VoidCallback? onRecommendClubTap;

  @override
  Widget build(BuildContext context) {
    final rec = recommendClub;
    return _CardBox(
      filled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            titleText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            descriptionText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          if (rec != null) ...[
            const SizedBox(height: FsSpacing.gapContentsXl),
            _CardBox(
              onTap: onRecommendClubTap,
              child: Row(
                children: [
                  Column(
                    children: [
                      const EmblemPlaceholder(),
                      const SizedBox(height: FsSpacing.gapContentsXs),
                      Text(
                        rec.rankText,
                        style: FsTypography.regularC3L13.copyWith(
                          color: FsColors.contentsSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: FsSpacing.gapContentsXl),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rec.clubName,
                          style: FsTypography.boldH6.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                        const SizedBox(height: FsSpacing.gapContentsXs),
                        Text(
                          rec.subText,
                          style: FsTypography.mediumC1.copyWith(
                            color: FsColors.contentsSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FsBadge(text: rec.badgeText, color: FsBadgeColor.grey300),
                ],
              ),
            ),
          ],
          const SizedBox(height: FsSpacing.gapContentsXl),
          Row(
            children: [
              Expanded(
                child: FsButton(
                  size: FsButtonSize.sm,
                  type: FsButtonType.line,
                  color: FsButtonColor.white,
                  btnText: startClubText,
                  onTap: onStartClubTap,
                ),
              ),
              const SizedBox(width: FsSpacing.gapContentsLg),
              Expanded(
                child: FsButton(
                  size: FsButtonSize.sm,
                  type: FsButtonType.withIcon,
                  color: FsButtonColor.white,
                  btnText: inviteCodeText,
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
        ],
      ),
    );
  }
}

/// 소속 없음 카드의 추천 클럽 행.
class RecommendClubData {
  const RecommendClubData({
    required this.clubName,
    required this.subText,
    required this.rankText,
    required this.badgeText,
  });

  final String clubName;
  final String subText;
  final String rankText;
  final String badgeText;
}

/// 시상대 카드 — 시안 '시상대' 안 카드 (폭 110).
class PodiumCard extends StatelessWidget {
  const PodiumCard({super.key, required this.data, this.onTap});

  final PodiumData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final first = data.isFirst;
    final badges = [
      for (final b in data.badgeTextList)
        FsBadge(text: b, color: FsBadgeColor.grey300),
    ];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        padding: EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContents2xs,
          vertical: first
              ? FsSpacing.paddingGlobal
              : FsSpacing.paddingContentsSm,
        ),
        decoration: BoxDecoration(
          color: FsColors.surfaceSecondary,
          border: Border.all(
            // 1위 테두리 gray/800 — Semantic 토큰 없음 (토큰 대기)
            color: first ? FsRawColors.grey800 : FsColors.borderSecondary,
            width: first ? FsStroke.thick : FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: FsColors.borderSecondary,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                data.rankText,
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsSm),
            EmblemPlaceholder(size: first ? 48 : 40),
            const SizedBox(height: FsSpacing.gapContentsSm),
            // 시안: 1위는 이름 · 점수 · 배지, 2 · 3위는 배지가 이름 위에도 있음
            if (!first && badges.length > 1) ...[
              badges.first,
              const SizedBox(height: FsSpacing.gapContentsSm),
            ],
            Text(
              data.clubName,
              textAlign: TextAlign.center,
              style: FsTypography.boldC0L12.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsSm),
            Text(
              data.scoreText,
              style: FsTypography.boldH12.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            if (badges.isNotEmpty) ...[
              const SizedBox(height: FsSpacing.gapContentsSm),
              badges.last,
            ],
          ],
        ),
      ),
    );
  }
}

/// 지역 1위 카드 — 시안 18:2086.
class RegionCard extends StatelessWidget {
  const RegionCard({
    super.key,
    required this.titleText,
    required this.basisText,
    required this.descriptionText,
    this.onTap,
  });

  final String titleText;
  final String basisText;
  final String descriptionText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _CardBox(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(
                  color: FsColors.contentsMuted,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: FsSpacing.gapContentsMd),
              Expanded(
                child: Text(
                  titleText,
                  style: FsTypography.boldH6.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
              ),
              Text(
                basisText,
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: FsSpacing.gapContentsMd),
          Text(
            descriptionText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 갱신 소식 — 시안 18:2095.
class UpdateList extends StatelessWidget {
  const UpdateList({super.key, required this.updateList});

  final List<String> updateList;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsMd,
        vertical: FsSpacing.paddingContents3xs,
      ),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(FsRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final text in updateList)
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: FsSpacing.paddingContentsSm,
              ),
              child: Text(
                text,
                style: FsTypography.regularH11.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// 주변 아지트 대회 카드 — 시안 18:2105.
class CompetitionCard extends StatelessWidget {
  const CompetitionCard({super.key, required this.data, this.onTap});

  final CompetitionCardData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _CardBox(
      onTap: onTap,
      child: Row(
        children: [
          const EmblemPlaceholder(),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        data.nameText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FsTypography.boldH6.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                    ),
                    if (data.myClubBadgeText != null)
                      FsBadge(text: data.myClubBadgeText!),
                  ],
                ),
                const SizedBox(height: FsSpacing.gapContentsSm),
                Text(
                  data.hostText,
                  style: FsTypography.mediumC1.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsSm),
                Row(
                  children: [
                    Text(
                      data.statusText,
                      style: FsTypography.boldC0L12.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                    const SizedBox(width: FsSpacing.gapContentsMd),
                    Text(
                      data.dDayText,
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
