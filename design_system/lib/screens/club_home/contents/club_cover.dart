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
    this.hasDownload = false,
    this.onDownloadTap,
    this.onAlarmTap,
    this.onSettingTap,
  });

  final String clubName;

  /// 대표 클럽이면 '대표'
  final String? primaryBadgeText;
  final VoidCallback? onBackTap;
  final VoidCallback? onClubSwitchTap;

  /// C1 운영진 이상 — 알림 왼쪽 CSV 저장 아이콘 (시안 20:10)
  final bool hasDownload;
  final VoidCallback? onDownloadTap;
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
            // C1 운영진 — 제목이 왼쪽(뒤로 아이콘 옆)으로 붙고 뒤에 CSV 아이콘
            left: hasDownload ? 50 : 0,
            child: Align(
              alignment: hasDownload ? Alignment.centerLeft : Alignment.center,
              child: SizedBox(
                // 앱바 높이 60 안에서 가운데
                height: 60,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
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
                    if (hasDownload) ...[
                      // 시안 icon · CSV 24 — 배지 뒤 18
                      const SizedBox(width: 18),
                      GestureDetector(
                        onTap: onDownloadTap,
                        behavior: HitTestBehavior.opaque,
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: Center(
                            child: SvgPicture.asset(
                              FsAssets.downloadThin,
                              width: 20,
                              height: 20,
                            ),
                          ),
                        ),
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
