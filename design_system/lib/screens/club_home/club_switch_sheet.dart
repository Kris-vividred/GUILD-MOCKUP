import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/divider/fs_divider.dart';
import '../../theme/fs_tokens.dart';

/// 클럽 전환 시트의 내 클럽 한 줄.
class SwitchClubData {
  const SwitchClubData({
    required this.clubName,
    required this.subText,
    this.primaryBadgeText,
  });

  final String clubName;

  /// '멤버 · 새 소식 2'
  final String subText;

  /// 대표 클럽이면 '대표'
  final String? primaryBadgeText;
}

/// B2 클럽 전환 시트에 보이는 값 (화면 뷰 약속).
class ClubSwitchSheetData {
  const ClubSwitchSheetData({
    required this.titleText,
    required this.clubList,
    required this.selectedIndex,
    this.changePrimaryText,
    required this.exploreText,
    required this.inviteCodeText,
    this.reserveNoticeText,
  });

  /// 대표 클럽 변경 신청 중 — '12월 1일부터 대표 클럽이 … 바뀌어요.' (B2-R)
  final String? reserveNoticeText;

  /// '내 클럽 2/10'
  final String titleText;
  final List<SwitchClubData> clubList;

  /// 지금 보고 있는 클럽 — 회색 바탕 · 체크
  final int selectedIndex;

  /// '대표 클럽 바꾸기' — 2개 이상 소속일 때만 (null 이면 숨김)
  final String? changePrimaryText;
  final String exploreText;
  final String inviteCodeText;
}

/// B2 클럽 전환 시트 — 시안 18:339 (시트 209:6166).
class ClubSwitchSheet extends StatelessWidget {
  const ClubSwitchSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onClubTap,
    this.onChangePrimaryTap,
    this.onExploreTap,
    this.onInviteCodeTap,
  });

  final ClubSwitchSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onClubTap;
  final VoidCallback? onChangePrimaryTap;
  final VoidCallback? onExploreTap;
  final VoidCallback? onInviteCodeTap;

  @override
  Widget build(BuildContext context) {
    final changePrimaryText = data.changePrimaryText;
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      hasBottomBtn: false,
      // 시안 contents 슬롯 — 위 20 · 아래 30 (허브 시트에는 아직 없음)
      content: Padding(
        padding: const EdgeInsets.only(
          top: FsSpacing.paddingContainerSm,
          bottom: FsSpacing.paddingContainerMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.clubList.length; i++) ...[
              if (i > 0) const SizedBox(height: FsSpacing.gapContentsXl),
              _ClubRow(
                data: data.clubList[i],
                isSelected: i == data.selectedIndex,
                onTap: onClubTap == null ? null : () => onClubTap!(i),
              ),
            ],
            if (data.reserveNoticeText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsXl),
              _ReserveNotice(text: data.reserveNoticeText!),
            ],
            const SizedBox(height: FsSpacing.gapContentsXl),
            const FsDivider(type: FsDividerType.thin),
            if (changePrimaryText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsXl),
              _MenuRow(text: changePrimaryText, onTap: onChangePrimaryTap),
            ],
            const SizedBox(height: FsSpacing.gapContentsXl),
            _MenuRow(text: data.exploreText, onTap: onExploreTap),
            const SizedBox(height: FsSpacing.gapContentsXl),
            _MenuRow(text: data.inviteCodeText, onTap: onInviteCodeTap),
          ],
        ),
      ),
    );
  }
}

/// 변경 예정 안내 — 회색 상자 · 달력 자리 16 · 회색 글 (시안 210:6050).
class _ReserveNotice extends StatelessWidget {
  const _ReserveNotice({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsMd,
        vertical: FsSpacing.paddingContentsSm,
      ),
      decoration: BoxDecoration(
        color: FsColors.contentsMuted,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Row(
        children: [
          Container(
            // 시안 '달력' 아이콘 자리 16 (아이콘 대기)
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: FsColors.borderSecondary,
              borderRadius: BorderRadius.circular(FsRadius.sm),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Expanded(
            child: Text(
              text,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 내 클럽 한 줄 — 엠블럼 원 36 · 이름 · 배지 · 아래 줄 · 체크 (시안 209:6221).
class _ClubRow extends StatelessWidget {
  const _ClubRow({required this.data, required this.isSelected, this.onTap});

  final SwitchClubData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
          vertical: FsSpacing.paddingContentsSm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? FsColors.contentsMuted : null,
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Row(
          children: [
            Container(
              // 시안 엠블럼 원 36 (토큰 대기)
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: FsColors.contentsMuted,
                shape: BoxShape.circle,
              ),
              child: Text(
                '엠블럼',
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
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
                      if (data.primaryBadgeText != null) ...[
                        const SizedBox(width: FsSpacing.gapContentsMd),
                        FsBadge(
                          color: FsBadgeColor.grey300,
                          text: data.primaryBadgeText!,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.subText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              SvgPicture.asset(FsAssets.checkMarkThin, width: 20, height: 20),
          ],
        ),
      ),
    );
  }
}

/// 아래 메뉴 한 줄 — 아이콘 자리 · 글자 · '>' (시안 209:6256).
class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
          vertical: FsSpacing.paddingContentsSm,
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: FsColors.contentsMuted,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Expanded(
              child: Text(
                text,
                style: FsTypography.regularH8.copyWith(
                  color: FsColors.contentsPrimary,
                ),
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
      ),
    );
  }
}
