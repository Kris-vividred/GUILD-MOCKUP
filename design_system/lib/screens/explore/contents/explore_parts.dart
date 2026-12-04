import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../assets.dart';
import '../../../components/chips/fs_chips.dart';
import '../../../theme/fs_tokens.dart';
import '../../common/contents/common_home_cards.dart';

/// 탐색 앱바 — 시안 '앱 헤더' 25:9 · '하위 헤더' 25:247.
///
/// 뒤로 · 제목 · 목록/지도 세그먼트(칩) · 벨. 허브 FsAppBar 에 세그먼트 칸이 없어
/// 화면 부분으로 그린다. 시안의 '<' 글자는 허브 뒤로 아이콘으로 바꿨다.
class ExploreHeader extends StatelessWidget {
  const ExploreHeader({
    super.key,
    required this.titleText,
    required this.segmentTextList,
    this.selectedSegmentIndex = 0,
    this.hasAlarm = false,
    this.onBackTap,
    this.onSegmentTap,
    this.onAlarmTap,
  });

  final String titleText;
  final List<String> segmentTextList;
  final int selectedSegmentIndex;
  final bool hasAlarm;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onSegmentTap;
  final VoidCallback? onAlarmTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      // 시안 앱 헤더 높이 52 — 허브 FsAppBar(60) 와 다름 (토큰 대기)
      height: 52,
      color: FsColors.backgroundPrimary,
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsXl,
      ),
      // 360 폭에서 좌우를 같은 폭으로 나누면 세그먼트 · 벨이 넘쳐서,
      // 제목은 뒤로 아이콘과 오른쪽 묶음 사이 가운데에 둔다 (남은 차이)
      child: Row(
        children: [
          GestureDetector(
            onTap: onBackTap,
            child: SvgPicture.asset(
              FsAssets.appbarArrowBack,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                FsColors.contentsPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Expanded(
            child: Text(
              titleText,
              textAlign: TextAlign.center,
              style: FsTypography.boldH2.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < segmentTextList.length; i++) ...[
                if (i > 0) const SizedBox(width: FsSpacing.gapContentsMd),
                FsFilter(
                  state: i == selectedSegmentIndex
                      ? FsFilterState.sel
                      : FsFilterState.nor,
                  chipsTextA: segmentTextList[i],
                  hasChipsTextB: false,
                  hasSymbol: false,
                  onTap: onSegmentTap == null ? null : () => onSegmentTap!(i),
                ),
              ],
              if (hasAlarm) ...[
                const SizedBox(width: FsSpacing.gapContentsLg),
                GestureDetector(
                  onTap: onAlarmTap,
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: Center(
                      child: SvgPicture.asset(
                        FsAssets.bellThin,
                        width: 22,
                        height: 22,
                        colorFilter: const ColorFilter.mode(
                          FsColors.contentsPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// 클럽 카드 한 장 (시안 '클럽 카드' 25:50).
class ClubCardData {
  const ClubCardData({
    required this.clubName,
    this.nameBadgeText,
    this.isMyClub = false,
    this.emblemCaptionText,
    required this.introText,
    required this.infoText,
    required this.agitText,
    required this.joinTypeText,
  });

  final String clubName;

  /// 이름 옆 배지 — '내 클럽'(검정) · '추가 가입'(회색)
  final String? nameBadgeText;

  /// 내 클럽 — 굵은 테두리 · 검정 배지
  final bool isMyClub;

  /// 엠블럼 아래 글자 (예: '2025년 1위')
  final String? emblemCaptionText;
  final String introText;

  /// 예: '경남 · 멤버 16/50 · 이번 달 전국 1위'
  final String infoText;

  /// 예: '아지트 가야스크린골프'
  final String agitText;

  /// 가입 방식 — 바로 가입 · 승인 후 가입 · 초대 코드
  final String joinTypeText;
}

/// 클럽 카드 — 탐색 목록 · 아지트 없는 클럽 시트.
class ClubCard extends StatelessWidget {
  const ClubCard({super.key, required this.data, this.onTap});

  final ClubCardData data;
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
            // 내 클럽 테두리 gray/800 — Semantic 없음 (토큰 대기)
            color: data.isMyClub
                ? FsRawColors.grey800
                : FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                const EmblemPlaceholder(size: 44),
                if (data.emblemCaptionText != null) ...[
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.emblemCaptionText!,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ],
            ),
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
                          style: FsTypography.boldH6.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                      ),
                      if (data.nameBadgeText != null) ...[
                        const SizedBox(width: FsSpacing.gapContentsMd),
                        FsBadge(
                          text: data.nameBadgeText!,
                          color: data.isMyClub
                              ? FsBadgeColor.grey900
                              : FsBadgeColor.grey300,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: FsSpacing.gapContentsSm),
                  Text(
                    data.introText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsSm),
                  Text(
                    data.infoText,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsSm),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          data.agitText,
                          style: FsTypography.regularC3L13.copyWith(
                            color: FsColors.contentsSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: FsSpacing.gapContentsMd),
                      FsBadge(
                        text: data.joinTypeText,
                        color: FsBadgeColor.grey300,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 지도 위 떠 있는 칩 — 시안 '떠 있는 칩' 81:3199 (흰 바탕 · 초록 글자).
class FloatingChip extends StatelessWidget {
  const FloatingChip({
    super.key,
    required this.text,
    this.hasRefreshIcon = true,
    this.onTap,
  });

  final String text;
  final bool hasRefreshIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
        ),
        decoration: BoxDecoration(
          color: FsColors.actionTertiary,
          border: Border.all(
            color: FsColors.borderTertiary,
            width: FsStroke.thin,
          ),
          borderRadius: BorderRadius.circular(FsRadius.full),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasRefreshIcon) ...[
              SvgPicture.asset(FsAssets.refresh, width: 16, height: 16),
              const SizedBox(width: FsSpacing.gapContentsSm),
            ],
            Text(
              text,
              style: FsTypography.mediumH7L14.copyWith(
                color: FsColors.actionPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
