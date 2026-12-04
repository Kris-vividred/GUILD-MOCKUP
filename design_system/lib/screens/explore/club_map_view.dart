import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';
import 'contents/explore_parts.dart';

/// 지역 줌 매장 마커 — 위치는 지도 영역 안 비율(0~1).
class StoreMarkerData {
  const StoreMarkerData({
    required this.x,
    required this.y,
    this.isSelected = false,
  });

  final double x;
  final double y;

  /// 고른 매장 — 굵은 테두리
  final bool isSelected;
}

/// 전국 줌 시·도 마커 — 검은 원 + 클럽 수 + 시·도 이름.
class RegionMarkerData {
  const RegionMarkerData({
    required this.countText,
    required this.regionText,
    required this.x,
    required this.y,
  });

  final String countText;
  final String regionText;
  final double x;
  final double y;
}

/// A1-1 클럽 지도에 보이는 값 (화면 뷰 약속).
class ClubMapViewData {
  const ClubMapViewData({
    required this.titleText,
    required this.segmentTextList,
    this.selectedSegmentIndex = 1,
    required this.topChipList,
    required this.mapPlaceholderText,
    this.storeMarkerList = const [],
    this.regionMarkerList = const [],
    this.hintText,
    required this.myStoreText,
    required this.copyrightText,
  });

  final String titleText;
  final List<String> segmentTextList;
  final int selectedSegmentIndex;

  /// 위쪽 떠 있는 칩 — '경남 >' · '전국' · '아지트 없는 클럽 1개 보기 >'
  final List<String> topChipList;

  /// 지도 자리 글자 (전국 줌은 마커가 있어 그리지 않음)
  final String mapPlaceholderText;

  /// 지역 줌
  final List<StoreMarkerData> storeMarkerList;

  /// 전국 줌
  final List<RegionMarkerData> regionMarkerList;

  /// 검은 말풍선 (전국 줌)
  final String? hintText;
  final String myStoreText;
  final String copyrightText;
}

/// A1-1 클럽 지도 — 시안 25:200 (지역 줌) · 25:246 (전국 줌).
///
/// 지도는 자리 표시만 그린다 (실제 지도 SDK 는 앱에서 이 자리에 끼운다).
class ClubMapView extends StatelessWidget {
  const ClubMapView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onSegmentTap,
    this.onTopChipTap,
    this.onStoreMarkerTap,
    this.onRegionMarkerTap,
    this.onMyStoreTap,
  });

  final ClubMapViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onSegmentTap;
  final ValueChanged<int>? onTopChipTap;
  final ValueChanged<int>? onStoreMarkerTap;
  final ValueChanged<int>? onRegionMarkerTap;
  final VoidCallback? onMyStoreTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          ExploreHeader(
            titleText: data.titleText,
            segmentTextList: data.segmentTextList,
            selectedSegmentIndex: data.selectedSegmentIndex,
            onBackTap: onBackTap,
            onSegmentTap: onSegmentTap,
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) => _map(c.maxWidth, c.maxHeight),
            ),
          ),
        ],
      ),
    );
  }

  Widget _map(double w, double h) {
    // 시안 여백 12 — padding/contents/md
    const inset = FsSpacing.paddingContentsMd;
    return ClipRect(
      child: Container(
        color: FsColors.contentsMuted,
        child: Stack(
          children: [
            if (data.regionMarkerList.isEmpty)
              Center(
                child: Text(
                  data.mapPlaceholderText,
                  style: FsTypography.regularH8.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
              ),
            for (var i = 0; i < data.storeMarkerList.length; i++)
              Positioned(
                left: data.storeMarkerList[i].x * w,
                top: data.storeMarkerList[i].y * h,
                child: GestureDetector(
                  onTap: onStoreMarkerTap == null
                      ? null
                      : () => onStoreMarkerTap!(i),
                  child: _StoreMarker(data: data.storeMarkerList[i]),
                ),
              ),
            for (var i = 0; i < data.regionMarkerList.length; i++)
              Positioned(
                left: data.regionMarkerList[i].x * w,
                top: data.regionMarkerList[i].y * h,
                child: GestureDetector(
                  onTap: onRegionMarkerTap == null
                      ? null
                      : () => onRegionMarkerTap!(i),
                  child: _RegionMarker(data: data.regionMarkerList[i]),
                ),
              ),
            Positioned(
              left: inset,
              top: inset,
              right: 0,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (var i = 0; i < data.topChipList.length; i++)
                      FloatingChip(
                        text: data.topChipList[i],
                        onTap: onTopChipTap == null
                            ? null
                            : () => onTopChipTap!(i),
                      ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: inset,
              right: 0,
              // 시안: 지도 아래에서 100 (40 + 30 + 30)
              bottom:
                  FsSpacing.paddingScreenBottom +
                  FsSpacing.paddingContainerMd * 2,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (data.hintText != null) _Hint(text: data.hintText!),
                  const Spacer(),
                  FloatingChip(
                    text: data.myStoreText,
                    hasRefreshIcon: false,
                    onTap: onMyStoreTap,
                  ),
                ],
              ),
            ),
            Positioned(
              left: inset,
              // 시안: 지도 아래에서 70 (40 + 30)
              bottom:
                  FsSpacing.paddingScreenBottom + FsSpacing.paddingContainerMd,
              child: Text(
                data.copyrightText,
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreMarker extends StatelessWidget {
  const _StoreMarker({required this.data});

  final StoreMarkerData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: FsColors.borderSecondary,
        border: Border.all(
          // 마커 테두리 gray/800 · gray/400 — Semantic 없음 (토큰 대기)
          color: data.isSelected ? FsRawColors.grey800 : FsRawColors.grey400,
          // 고른 마커 테두리 3 — Stroke 토큰 없음 (토큰 대기)
          width: data.isSelected ? 3 : FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
    );
  }
}

class _RegionMarker extends StatelessWidget {
  const _RegionMarker({required this.data});

  final RegionMarkerData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: FsRawColors.grey800,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            data.countText,
            style: FsTypography.regularH11.copyWith(
              color: FsColors.contentsWhite,
            ),
          ),
        ),
        const SizedBox(height: FsSpacing.gapContentsXs),
        Text(
          data.regionText,
          style: FsTypography.boldC2L13.copyWith(
            color: FsColors.contentsPrimary,
          ),
        ),
      ],
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsSm,
        vertical: FsSpacing.paddingContents2xs,
      ),
      decoration: BoxDecoration(
        color: FsRawColors.grey800,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Text(
        text,
        style: FsTypography.regularC3L13.copyWith(
          color: FsColors.contentsWhite,
        ),
      ),
    );
  }
}
