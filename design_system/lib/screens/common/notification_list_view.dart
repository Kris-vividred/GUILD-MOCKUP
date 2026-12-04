import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/chips/fs_chips.dart';
import '../../theme/fs_tokens.dart';
import '../view_state.dart';

/// 알림 한 줄.
class NotificationData {
  const NotificationData({
    required this.clubName,
    required this.titleText,
    required this.subText,
    required this.timeText,
    this.isUnread = false,
  });

  final String clubName;
  final String titleText;
  final String subText;
  final String timeText;

  /// 안 읽음 — 회색 바탕 + 점
  final bool isUnread;
}

/// 알림 묶음 — 머리 글자(이번 주 · 지난 알림) + 행.
class NotificationSectionData {
  const NotificationSectionData({
    required this.headerText,
    required this.notificationList,
  });

  final String headerText;
  final List<NotificationData> notificationList;
}

/// B3 알림 목록에 보이는 값 (화면 뷰 약속).
class NotificationListViewData {
  const NotificationListViewData({
    required this.titleText,
    required this.readAllText,
    required this.filterList,
    this.selectedFilterIndex = 0,
    required this.sectionList,
    required this.emptyText,
  });

  final String titleText;
  final String readAllText;
  final List<String> filterList;
  final int selectedFilterIndex;
  final List<NotificationSectionData> sectionList;
  final String emptyText;
}

/// B3 알림 목록 — 시안 Wireframe 18:2262 (알림 있음) · 18:2241 (빈 상태).
class NotificationListView extends StatelessWidget {
  const NotificationListView({
    super.key,
    required this.data,
    this.viewState = ViewState.loaded,
    this.onBackTap,
    this.onSettingTap,
    this.onReadAllTap,
    this.onFilterTap,
    this.onNotificationTap,
  });

  final NotificationListViewData data;
  final ViewState viewState;
  final VoidCallback? onBackTap;
  final VoidCallback? onSettingTap;
  final VoidCallback? onReadAllTap;
  final ValueChanged<int>? onFilterTap;

  /// (묶음 순번, 행 순번)
  final void Function(int section, int index)? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            titleText: data.titleText,
            hasIconRight2nd: false,
            hasBtnText: true,
            btnText: data.readAllText,
            onIconLeft: onBackTap,
            onIconRight1st: onSettingTap,
            onBtnText: onReadAllTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _FilterRow(
                    filterList: data.filterList,
                    selectedIndex: data.selectedFilterIndex,
                    onTap: onFilterTap,
                  ),
                  if (viewState == ViewState.empty)
                    _Empty(text: data.emptyText)
                  else
                    for (var s = 0; s < data.sectionList.length; s++) ...[
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      Text(
                        data.sectionList[s].headerText,
                        style: FsTypography.boldC0L12.copyWith(
                          color: FsColors.contentsSecondary,
                        ),
                      ),
                      for (
                        var i = 0;
                        i < data.sectionList[s].notificationList.length;
                        i++
                      ) ...[
                        const SizedBox(height: FsSpacing.gapContents2xl),
                        _NotificationRow(
                          data: data.sectionList[s].notificationList[i],
                          onTap: onNotificationTap == null
                              ? null
                              : () => onNotificationTap!(s, i),
                        ),
                      ],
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

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.filterList,
    required this.selectedIndex,
    this.onTap,
  });

  final List<String> filterList;
  final int selectedIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < filterList.length; i++) ...[
            if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
            FsFilter(
              state: i == selectedIndex ? FsFilterState.sel : FsFilterState.nor,
              chipsTextA: filterList[i],
              hasChipsTextB: false,
              hasSymbol: false,
              onTap: onTap == null ? null : () => onTap!(i),
            ),
          ],
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsXl,
        vertical: FsSpacing.paddingContainerLastBottom,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: SvgPicture.asset(
                FsAssets.bellThin,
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
            text,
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

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.data, this.onTap});

  final NotificationData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final unread = data.isUnread;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsXs,
          vertical: FsSpacing.paddingContentsSm,
        ),
        decoration: BoxDecoration(
          color: unread ? FsColors.contentsMuted : FsColors.surfacePrimary,
          borderRadius: BorderRadius.circular(FsRadius.md),
          border: unread
              ? null
              : const Border(
                  bottom: BorderSide(
                    color: FsColors.borderSecondary,
                    width: FsStroke.default_,
                  ),
                ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: FsSpacing.paddingContents2xs),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  // 안 읽음 점 gray/800 — Semantic 없음 (토큰 대기)
                  color: unread ? FsRawColors.grey800 : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: FsSpacing.gapContentsSm,
                    runSpacing: FsSpacing.gapContentsXs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        data.clubName,
                        style: FsTypography.boldC0L12.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                      Text(
                        data.titleText,
                        style: FsTypography.regularH8.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.subText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.timeText,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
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
