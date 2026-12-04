import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../theme/fs_tokens.dart';

/// F6 클럽 해산 확인(막힘)에 보이는 값 (화면 뷰 약속).
class DissolveBlockedViewData {
  const DissolveBlockedViewData({
    required this.titleText,
    required this.warningText,
  });

  /// '강남 버디클럽 설정'
  final String titleText;

  /// '진행 중인 대회가 끝나야 해산할 수 있어요'
  final String warningText;
}

/// F6 클럽 해산 확인 — 시안 19:977. 진행 중인 대회가 있어 막힌 상태로,
/// 경고 배너 하나만 보인다.
class DissolveBlockedView extends StatelessWidget {
  const DissolveBlockedView({super.key, required this.data, this.onBackTap});

  final DissolveBlockedViewData data;
  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            titleText: data.titleText,
            hasIconRight1st: false,
            hasIconRight2nd: false,
            onIconLeft: onBackTap,
          ),
          Padding(
            padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
            child: Container(
              padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
              decoration: BoxDecoration(
                color: FsColors.contentsMuted,
                border: Border.all(
                  color: FsColors.borderSecondary,
                  width: FsStroke.default_,
                ),
                borderRadius: BorderRadius.circular(FsRadius.md),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: Center(
                      child: SvgPicture.asset(
                        FsAssets.warningThin,
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: FsSpacing.gapContentsLg),
                  Expanded(
                    child: Text(
                      data.warningText,
                      style: FsTypography.boldH12.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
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
