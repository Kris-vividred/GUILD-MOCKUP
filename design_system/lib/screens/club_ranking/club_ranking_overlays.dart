import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../theme/fs_tokens.dart';

/// 기간 한 줄 — '2026년 11월' · '진행 중'.
class RankingPeriodOptionData {
  const RankingPeriodOptionData({
    required this.periodText,
    required this.statusText,
  });

  final String periodText;

  /// '진행 중' · '확정'
  final String statusText;
}

/// C-P 기간 고르기 시트에 보이는 값 (화면 뷰 약속).
class RankingPeriodSheetData {
  const RankingPeriodSheetData({
    required this.titleText,
    required this.periodList,
    this.selectedIndex = 0,
  });

  final String titleText;
  final List<RankingPeriodOptionData> periodList;
  final int selectedIndex;
}

/// C-P 기간 고르기 시트 — 시안 20:487 (시트 209:6612).
class RankingPeriodSheet extends StatelessWidget {
  const RankingPeriodSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onPeriodTap,
  });

  final RankingPeriodSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onPeriodTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      hasBottomBtn: false,
      // 시안 contents 슬롯 — 위 20 · 아래 30 (허브 시트에는 아직 없음)
      content: Padding(
        padding: const EdgeInsets.only(
          top: FsSpacing.paddingContainerSm,
          bottom: FsSpacing.paddingContainerMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.periodList.length; i++) ...[
              if (i > 0) const SizedBox(height: FsSpacing.gapContentsXl),
              _PeriodRow(
                data: data.periodList[i],
                isSelected: i == data.selectedIndex,
                onTap: onPeriodTap == null ? null : () => onPeriodTap!(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PeriodRow extends StatelessWidget {
  const _PeriodRow({required this.data, required this.isSelected, this.onTap});

  final RankingPeriodOptionData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
          vertical: FsSpacing.paddingContentsSm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? FsColors.contentsMuted : null,
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.periodText,
                    style: FsTypography.boldH6.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.statusText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: FsSpacing.gapContentsXl),
              // 시안 '체크' 자리 20 — 체크 아이콘으로 대신 (아이콘 대기)
              SizedBox(
                width: 20,
                height: 20,
                child: Center(
                  child: SvgPicture.asset(
                    FsAssets.checkMarkThin,
                    width: 14,
                    height: 14,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
