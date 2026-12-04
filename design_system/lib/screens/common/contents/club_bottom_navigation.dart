import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../assets.dart';
import '../../../theme/fs_tokens.dart';

/// 클럽 앱 하단 탭 — 시안 navigation (360:5787).
///
/// 허브 Bottom Navigation(홈 · 리포트 · QR …)과 탭 구성이 달라 화면 부분으로
/// 그렸다 (결정 필요: 허브 컴포넌트에 클럽 앱 변형을 둘지).
/// 하단 inset 은 그리지 않고, 앱에서 58 + inset 으로 배경을 늘린다 (09 Safe Area).
class ClubBottomNavigation extends StatelessWidget {
  const ClubBottomNavigation({
    super.key,
    required this.tabTextList,
    this.selectedIndex = 0,
    this.onTabTap,
    this.onBackTap,
  });

  /// 탭 글자 — 시안 '클럽 · 랭킹 · 발견 · MY 클럽'
  final List<String> tabTextList;

  /// 고른 탭 (0부터)
  final int selectedIndex;

  final ValueChanged<int>? onTabTap;
  final VoidCallback? onBackTap;

  static const _icons = [
    FsAssets.appbarBookmark,
    FsAssets.clubColor,
    FsAssets.pinDefault,
    FsAssets.appbarBookmark,
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsXl,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBackTap,
            child: Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: FsColors.contentsMuted,
                shape: BoxShape.circle,
                boxShadow: FsShadow.floating,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                FsAssets.navArrowBack,
                width: 24,
                height: 24,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: Container(
              height: 58,
              padding: const EdgeInsets.symmetric(
                horizontal: FsSpacing.paddingContentsSm,
                vertical: FsSpacing.paddingContents3xs,
              ),
              decoration: const BoxDecoration(
                color: FsColors.surfacePrimary,
                borderRadius: BorderRadius.all(Radius.circular(FsRadius.full)),
                boxShadow: FsShadow.floating,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var i = 0; i < tabTextList.length; i++)
                    _Tab(
                      text: tabTextList[i],
                      icon: _icons[i % _icons.length],
                      isSelected: i == selectedIndex,
                      // main/club 은 흰 무늬가 있어 색을 덮지 않는다
                      keepIconColor:
                          _icons[i % _icons.length] == FsAssets.clubColor,
                      onTap: onTabTap == null ? null : () => onTabTap!(i),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.text,
    required this.icon,
    required this.isSelected,
    required this.keepIconColor,
    this.onTap,
  });

  final String text;
  final String icon;
  final bool isSelected;
  final bool keepIconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? FsColors.contentsPrimary
        : FsColors.contentsSecondary;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56,
        // 시안 라벨 높이 11 (bold/c2 · 행간 100%) 보다 코드 토큰 행간(13)이 커서
        // 탭 안 위아래 여백(4) 대신 가운데 정렬로 맞춘다 (남은 차이)
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                icon,
                width: 24,
                height: 24,
                colorFilter: keepIconColor
                    ? null
                    : ColorFilter.mode(
                        isSelected ? color : FsColors.contentsTertiary,
                        BlendMode.srcIn,
                      ),
              ),
              const SizedBox(height: FsSpacing.gapContentsMd),
              Text(
                text,
                textAlign: TextAlign.center,
                style: FsTypography.boldC2L13.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
