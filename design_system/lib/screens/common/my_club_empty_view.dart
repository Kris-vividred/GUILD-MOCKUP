import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../theme/fs_tokens.dart';
import 'contents/club_bottom_navigation.dart';

/// B4 내 클럽 빈 상태에 보이는 값 (화면 뷰 약속).
class MyClubEmptyViewData {
  const MyClubEmptyViewData({
    required this.titleText,
    required this.emptyTitleText,
    required this.emptyDescriptionText,
    this.waitingText,
    required this.exploreText,
    required this.tabTextList,
    this.navSelectedIndex = 0,
  });

  final String titleText;
  final String emptyTitleText;
  final String emptyDescriptionText;

  /// 가입 신청 대기 중이면 '판교 이글스 · 승인 대기 중', 아니면 null (B4-W)
  final String? waitingText;
  final String exploreText;
  final List<String> tabTextList;
  final int navSelectedIndex;
}

/// B4 내 클럽 빈 상태 — 시안 Wireframe 18:2352 · 41:694 (가입 신청 대기).
class MyClubEmptyView extends StatelessWidget {
  const MyClubEmptyView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onAlarmTap,
    this.onExploreTap,
    this.onNavTap,
    this.onNavBackTap,
  });

  final MyClubEmptyViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onExploreTap;
  final ValueChanged<int>? onNavTap;
  final VoidCallback? onNavBackTap;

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
            iconRight1st: FsAssets.alertSolid,
            iconRight1stColor: FsColors.contentsTertiary,
            onIconLeft: onBackTap,
            onIconRight1st: onAlarmTap,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: FsColors.contentsMuted,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '방패',
                        style: FsTypography.regularC3L13.copyWith(
                          color: FsColors.contentsSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: FsSpacing.gapContents2xl),
                    Text(
                      data.emptyTitleText,
                      textAlign: TextAlign.center,
                      style: FsTypography.boldH6.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                    const SizedBox(height: FsSpacing.gapContents2xl),
                    Text(
                      data.emptyDescriptionText,
                      textAlign: TextAlign.center,
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                    if (data.waitingText != null) ...[
                      const SizedBox(height: FsSpacing.gapContents2xl),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: FsSpacing.paddingContentsXs,
                          vertical: FsSpacing.paddingContents3xs,
                        ),
                        child: Text(
                          data.waitingText!,
                          style: FsTypography.boldC0L12.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: FsSpacing.gapContents2xl),
                    FsButton(
                      size: FsButtonSize.sm,
                      type: FsButtonType.withIcon,
                      color: FsButtonColor.white,
                      btnText: data.exploreText,
                      iconSlot: SvgPicture.asset(
                        FsAssets.calendar,
                        width: 16,
                        height: 16,
                      ),
                      onTap: onExploreTap,
                    ),
                  ],
                ),
              ),
            ),
          ),
          ClubBottomNavigation(
            tabTextList: data.tabTextList,
            selectedIndex: data.navSelectedIndex,
            onTabTap: onNavTap,
            onBackTap: onNavBackTap,
          ),
        ],
      ),
    );
  }
}
