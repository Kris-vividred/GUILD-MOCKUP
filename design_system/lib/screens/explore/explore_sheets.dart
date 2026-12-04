import 'package:flutter/material.dart';

import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';
import 'contents/explore_parts.dart';

// ─────────────────────────────────────────────
// A1-S 기준 매장 바꾸기 시트 — 시안 25:128
// ─────────────────────────────────────────────

/// 매장 한 줄.
class StoreRowData {
  const StoreRowData({required this.storeName, required this.regionText});

  final String storeName;
  final String regionText;
}

/// A1-S 기준 매장 바꾸기 시트에 보이는 값 (화면 뷰 약속).
class StoreSelectSheetData {
  const StoreSelectSheetData({
    required this.titleText,
    required this.searchPlaceholderText,
    required this.thumbnailText,
    required this.storeList,
  });

  final String titleText;
  final String searchPlaceholderText;

  /// 매장 썸네일 자리 글자
  final String thumbnailText;
  final List<StoreRowData> storeList;
}

/// A1-S 기준 매장 바꾸기 시트.
class StoreSelectSheet extends StatelessWidget {
  const StoreSelectSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onStoreTap,
  });

  final StoreSelectSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onStoreTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      hasBottomBtn: false,
      onBtnR: onCloseTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FsInputDefault(
            hasLabel: false,
            textPlaceholder: data.searchPlaceholderText,
            hasErase: false,
            hasFoot: false,
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          for (var i = 0; i < data.storeList.length; i++)
            _StoreRow(
              data: data.storeList[i],
              thumbnailText: data.thumbnailText,
              onTap: onStoreTap == null ? null : () => onStoreTap!(i),
            ),
        ],
      ),
    );
  }
}

class _StoreRow extends StatelessWidget {
  const _StoreRow({
    required this.data,
    required this.thumbnailText,
    this.onTap,
  });

  final StoreRowData data;
  final String thumbnailText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContentsMd,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: FsColors.borderSecondary,
              width: FsStroke.default_,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: FsColors.contentsMuted,
                borderRadius: BorderRadius.circular(FsRadius.sm),
              ),
              alignment: Alignment.center,
              child: Text(
                thumbnailText,
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContents2xl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.storeName,
                    style: FsTypography.regularH8.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.regionText,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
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

// ─────────────────────────────────────────────
// A1-1a 매장 클럽 시트 — 시안 25:326
// ─────────────────────────────────────────────

/// 매장 클럽 시트의 클럽 한 줄.
class StoreClubRowData {
  const StoreClubRowData({
    required this.clubName,
    this.nameBadgeText,
    this.isMyClub = false,
    required this.infoText,
    required this.joinTypeText,
  });

  final String clubName;
  final String? nameBadgeText;
  final bool isMyClub;
  final String infoText;
  final String joinTypeText;
}

/// A1-1a 매장 클럽 시트에 보이는 값 (화면 뷰 약속).
class StoreClubSheetData {
  const StoreClubSheetData({
    required this.storeName,
    required this.addressText,
    required this.sectionTitleText,
    required this.clubList,
  });

  final String storeName;

  /// 예: '경남 김해시 · 경남 지역'
  final String addressText;
  final String sectionTitleText;
  final List<StoreClubRowData> clubList;
}

/// A1-1a 매장 클럽 시트.
class StoreClubSheet extends StatelessWidget {
  const StoreClubSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onClubTap,
  });

  final StoreClubSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onClubTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.storeName,
      hasBottomBtn: false,
      onBtnR: onCloseTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            data.addressText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            data.sectionTitleText,
            style: FsTypography.boldH12.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          for (var i = 0; i < data.clubList.length; i++) ...[
            const SizedBox(height: FsSpacing.gapContentsXl),
            _StoreClubRow(
              data: data.clubList[i],
              onTap: onClubTap == null ? null : () => onClubTap!(i),
            ),
          ],
        ],
      ),
    );
  }
}

class _StoreClubRow extends StatelessWidget {
  const _StoreClubRow({required this.data, this.onTap});

  final StoreClubRowData data;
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
          children: [
            const EmblemPlaceholder(),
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
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.infoText,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsXl),
            FsBadge(text: data.joinTypeText, color: FsBadgeColor.grey300),
            const SizedBox(width: FsSpacing.gapContentsXl),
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

// ─────────────────────────────────────────────
// A1-1b 지역 정보 시트 — 시안 25:394
// ─────────────────────────────────────────────

/// 지역 한 줄.
class RegionRowData {
  const RegionRowData({required this.regionText, required this.statusText});

  final String regionText;

  /// 예: '준비 중 · 클럽 1개'
  final String statusText;
}

/// A1-1b 지역 정보 시트에 보이는 값 (화면 뷰 약속).
class RegionInfoSheetData {
  const RegionInfoSheetData({
    required this.titleText,
    required this.descriptionText,
    required this.regionList,
  });

  final String titleText;
  final String descriptionText;

  // 지역 원 안 아이콘(시안 '모래시계' 자리 글자)은 아이콘이 정해지면 넣는다
  final List<RegionRowData> regionList;
}

/// A1-1b 지역 정보 시트.
class RegionInfoSheet extends StatelessWidget {
  const RegionInfoSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onRegionTap,
  });

  final RegionInfoSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onRegionTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      hasBottomBtn: false,
      onBtnR: onCloseTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            data.descriptionText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          for (var i = 0; i < data.regionList.length; i++) ...[
            const SizedBox(height: FsSpacing.gapContentsXl),
            GestureDetector(
              onTap: onRegionTap == null ? null : () => onRegionTap!(i),
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: FsColors.contentsMuted,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: FsSpacing.gapContentsXl),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.regionList[i].regionText,
                          style: FsTypography.boldH12.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                        const SizedBox(height: FsSpacing.gapContentsXs),
                        Text(
                          data.regionList[i].statusText,
                          style: FsTypography.mediumC1.copyWith(
                            color: FsColors.contentsSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// A1-1c 아지트 없는 클럽 시트 — 시안 27:8
// ─────────────────────────────────────────────

/// A1-1c 아지트 없는 클럽 시트에 보이는 값 (화면 뷰 약속).
class NoAgitClubSheetData {
  const NoAgitClubSheetData({
    required this.titleText,
    required this.descriptionText,
    required this.clubList,
  });

  final String titleText;
  final String descriptionText;
  final List<ClubCardData> clubList;
}

/// A1-1c 아지트 없는 클럽 시트.
class NoAgitClubSheet extends StatelessWidget {
  const NoAgitClubSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onClubTap,
  });

  final NoAgitClubSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onClubTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      hasBottomBtn: false,
      onBtnR: onCloseTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            data.descriptionText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          for (var i = 0; i < data.clubList.length; i++) ...[
            const SizedBox(height: FsSpacing.gapContentsXl),
            ClubCard(
              data: data.clubList[i],
              onTap: onClubTap == null ? null : () => onClubTap!(i),
            ),
          ],
        ],
      ),
    );
  }
}
