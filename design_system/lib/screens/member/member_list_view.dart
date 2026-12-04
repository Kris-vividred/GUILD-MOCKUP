import 'package:flutter/material.dart';

import '../../components/tab/fs_tab.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../club_home/contents/club_cover.dart';
import 'contents/member_parts.dart';

/// 멤버 목록 한 묶음 — '마스터' · '운영진 1/3' · '멤버 14'.
class MemberGroupData {
  const MemberGroupData({required this.titleText, required this.rowList});

  final String titleText;
  final List<MemberRowData> rowList;
}

/// E1 멤버 목록에 보이는 값 (화면 뷰 약속).
class MemberListViewData {
  const MemberListViewData({
    required this.clubName,
    this.primaryBadgeText,
    this.isStaff = false,
    required this.tabTextList,
    this.selectedTabIndex = 3,
    required this.countText,
    this.inviteText,
    required this.searchPlaceholderText,
    required this.groupList,
    this.toastText,
  });

  final String clubName;
  final String? primaryBadgeText;

  /// 운영진 이상 — 초대 코드 공유 · 행마다 '…'
  final bool isStaff;

  /// 홈 · 랭킹 · 대회 · 멤버
  final List<String> tabTextList;
  final int selectedTabIndex;

  /// '멤버 16/50'
  final String countText;

  /// '초대 코드 공유' — 운영진 이상만. 일반 멤버는 null
  final String? inviteText;

  /// '닉네임으로 찾기'
  final String searchPlaceholderText;
  final List<MemberGroupData> groupList;

  /// 확인 뒤 돌아왔을 때 아래 토스트
  final String? toastText;
}

/// E1 멤버 목록 — 시안 18:1281 (운영진 이상). 일반 멤버 보기 36:555.
class MemberListView extends StatelessWidget {
  const MemberListView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onClubSwitchTap,
    this.onAlarmTap,
    this.onSettingTap,
    this.onTabTap,
    this.onInviteTap,
    this.onRowTap,
    this.onMoreTap,
  });

  final MemberListViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onClubSwitchTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onSettingTap;
  final ValueChanged<int>? onTabTap;
  final VoidCallback? onInviteTap;

  /// 행 — E1-1 멤버 상세
  final ValueChanged<MemberRowData>? onRowTap;

  /// '…' — E3 멤버 관리
  final ValueChanged<MemberRowData>? onMoreTap;

  @override
  Widget build(BuildContext context) {
    final inviteText = data.inviteText;
    final children = <Widget>[
      Row(
        children: [
          Expanded(
            child: Text(
              data.countText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
          if (inviteText != null)
            GestureDetector(
              onTap: onInviteTap,
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  // 시안 아이콘 자리 16 (아이콘 대기)
                  const CirclePlaceholder(size: 16),
                  const SizedBox(width: FsSpacing.gapContentsMd),
                  Text(
                    inviteText,
                    style: FsTypography.boldC0L12.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      FsInputDefault(
        hasLabel: false,
        textPlaceholder: data.searchPlaceholderText,
        hasErase: false,
        hasFoot: false,
      ),
      for (final group in data.groupList)
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              group.titleText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsLg),
            for (final row in group.rowList)
              MemberRow(
                data: row,
                hasMore: data.isStaff,
                onTap: onRowTap == null ? null : () => onRowTap!(row),
                onMoreTap: onMoreTap == null ? null : () => onMoreTap!(row),
              ),
          ],
        ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClubCover(
                  clubName: data.clubName,
                  primaryBadgeText: data.primaryBadgeText,
                  onBackTap: onBackTap,
                  onClubSwitchTap: onClubSwitchTap,
                  onAlarmTap: onAlarmTap,
                  onSettingTap: onSettingTap,
                ),
                FsTabCombination(
                  type: FsTabCombinationType.normal,
                  tabs: data.tabTextList,
                  selectedIndex: data.selectedTabIndex,
                  onChange: onTabTap,
                ),
                Padding(
                  padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < children.length; i++) ...[
                        if (i > 0)
                          const SizedBox(height: FsSpacing.gapContents2xl),
                        children[i],
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (data.toastText != null)
            Positioned(
              left: FsSpacing.paddingContentsMd,
              right: FsSpacing.paddingContentsMd,
              bottom: FsSpacing.paddingScreenBottom,
              child: FsToast(textNotice: data.toastText!),
            ),
        ],
      ),
    );
  }
}
