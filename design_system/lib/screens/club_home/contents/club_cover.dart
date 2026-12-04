import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../assets.dart';
import '../../../components/app_bar/fs_app_bar.dart';
import '../../../components/chips/fs_chips.dart';
import '../../../theme/fs_tokens.dart';

/// 내 클럽 위 커버 240 — B1 · D1 · C1 공통.
/// 위 커버 240 (회색 자리) · 투명 앱바 · 클럽 이름 ⌄ · 대표 배지 (시안 137:27303).
class ClubCover extends StatelessWidget {
  const ClubCover({
    super.key,
    required this.clubName,
    this.primaryBadgeText,
    this.onBackTap,
    this.onClubSwitchTap,
    this.onAlarmTap,
    this.onSettingTap,
  });

  final String clubName;

  /// 대표 클럽이면 '대표'
  final String? primaryBadgeText;
  final VoidCallback? onBackTap;
  final VoidCallback? onClubSwitchTap;
  final VoidCallback? onAlarmTap;
  final VoidCallback? onSettingTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      // 시안 커버 이미지 자리 240 (토큰 대기)
      height: 240,
      color: FsColors.contentsMuted,
      alignment: Alignment.topCenter,
      child: Stack(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            theme: FsAppBarTheme.transparentLight,
            // 제목 자리에 배지가 붙어 허브 앱바 제목 대신 아래 Row 로 그린다
            hasTitle: false,
            iconRight1st: FsAssets.alertSolid,
            iconRight2nd: FsAssets.appbarSetting,
            onIconLeft: onBackTap,
            onIconRight1st: onAlarmTap,
            onIconRight2nd: onSettingTap,
          ),
          Positioned.fill(
            child: Center(
              child: GestureDetector(
                onTap: onClubSwitchTap,
                behavior: HitTestBehavior.opaque,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      clubName,
                      style: FsTypography.boldH4.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                    const SizedBox(width: FsSpacing.gapContentsXs),
                    SvgPicture.asset(
                      FsAssets.sortBlackMore,
                      colorFilter: const ColorFilter.mode(
                        FsColors.contentsPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    if (primaryBadgeText != null) ...[
                      const SizedBox(width: FsSpacing.gapContentsSm),
                      FsBadge(
                        color: FsBadgeColor.brand,
                        text: primaryBadgeText!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
