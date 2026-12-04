import 'package:flutter/material.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/divider/fs_divider.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import 'contents/setting_parts.dart';

/// 설정 묶음 — '내 설정' · '클럽 관리' · '마스터 전용'.
class SettingGroupData {
  const SettingGroupData({required this.titleText, required this.rowList});

  final String titleText;
  final List<SettingRowData> rowList;
}

/// F1 클럽 설정에 보이는 값 (화면 뷰 약속).
class ClubSettingViewData {
  const ClubSettingViewData({
    required this.titleText,
    required this.groupList,
    this.leaveRow,
    this.leaveButtonText,
    this.toastText,
  });

  /// '강남 버디클럽 설정'
  final String titleText;
  final List<SettingGroupData> groupList;

  /// 운영진 이상 — 구분선 아래 '클럽 탈퇴' 행 (마스터는 회색)
  final SettingRowData? leaveRow;

  /// 일반 멤버 — 구분선 아래 '클럽 탈퇴' 선 버튼
  final String? leaveButtonText;

  /// 확인 뒤 돌아왔을 때 아래 토스트
  final String? toastText;
}

/// F1 클럽 설정 — 시안 19:82 (운영진 이상). 일반 멤버 보기 36:681.
class ClubSettingView extends StatelessWidget {
  const ClubSettingView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onListTap,
    this.onRowTap,
    this.onLeaveTap,
  });

  final ClubSettingViewData data;
  final VoidCallback? onBackTap;

  /// 앱바 오른쪽 목록 아이콘
  final VoidCallback? onListTap;

  /// 행 — 행 제목으로 어디로 갈지 고른다
  final ValueChanged<SettingRowData>? onRowTap;
  final VoidCallback? onLeaveTap;

  @override
  Widget build(BuildContext context) {
    final leaveRow = data.leaveRow;
    final children = <Widget>[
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
            for (final row in group.rowList)
              SettingRow(
                data: row,
                onTap: onRowTap == null ? null : () => onRowTap!(row),
              ),
          ],
        ),
      const FsDivider(type: FsDividerType.thin),
      if (leaveRow != null) SettingRow(data: leaveRow, onTap: onLeaveTap),
      if (data.leaveButtonText != null)
        FsButton(
          size: FsButtonSize.sm,
          type: FsButtonType.line,
          btnText: data.leaveButtonText!,
          onTap: onLeaveTap,
        ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Stack(
        children: [
          Column(
            children: [
              FsAppBar(
                state: FsAppBarState.center,
                titleText: data.titleText,
                iconRight1st: FsAssets.appbarList,
                hasIconRight2nd: false,
                onIconLeft: onBackTap,
                onIconRight1st: onListTap,
              ),
              Expanded(
                child: SingleChildScrollView(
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
              ),
            ],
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
