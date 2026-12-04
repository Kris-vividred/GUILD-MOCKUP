import 'package:flutter/material.dart';

import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/checkbox/fs_checkbox.dart';
import '../../components/divider/fs_divider.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';
import '../competition/contents/competition_parts.dart';

/// 저장할 거리 한 줄 — '내부 랭킹' · '종합 · 월간'.
class ExportTargetData {
  const ExportTargetData({required this.titleText, required this.subText});

  final String titleText;
  final String subText;
}

/// C4 CSV로 저장에 보이는 값 (화면 뷰 약속).
class RankingExportViewData {
  const RankingExportViewData({
    required this.titleText,
    required this.guideText,
    required this.questionText,
    required this.targetList,
    this.selectedTargetIndex = 0,
    required this.periodTitleText,
    required this.periodList,
    this.selectedPeriodIndex = 1,
    required this.periodPlaceholderText,
    this.periodValueText,
    required this.categoryTitleText,
    required this.categoryList,
    this.selectedCategoryIndex = 0,
    required this.saveText,
  });

  /// 앱바 — 'CSV로 저장'
  final String titleText;

  /// '닉네임과 수치만 담겨요.'
  final String guideText;

  /// '무엇을 저장할까요?'
  final String questionText;

  /// 내부 랭킹 · 대회 결과 · 활동 점수
  final List<ExportTargetData> targetList;
  final int selectedTargetIndex;

  /// 아래는 '내부 랭킹'을 골랐을 때 — 기간 · 부문
  final String periodTitleText;
  final List<String> periodList;
  final int selectedPeriodIndex;

  /// 드롭다운 — '현재 기간'
  final String periodPlaceholderText;
  final String? periodValueText;
  final String categoryTitleText;
  final List<String> categoryList;
  final int selectedCategoryIndex;
  final String saveText;
}

/// C4 CSV로 저장 — 시안 20:556.
class RankingExportView extends StatelessWidget {
  const RankingExportView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onTargetTap,
    this.onPeriodTap,
    this.onPeriodDropdownTap,
    this.onCategoryTap,
    this.onSaveTap,
  });

  final RankingExportViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onTargetTap;
  final ValueChanged<int>? onPeriodTap;
  final VoidCallback? onPeriodDropdownTap;
  final ValueChanged<int>? onCategoryTap;
  final VoidCallback? onSaveTap;

  @override
  Widget build(BuildContext context) {
    final title = FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary);
    final children = <Widget>[
      Text(
        data.guideText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Text(data.questionText, style: title),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < data.targetList.length; i++)
            _TargetRow(
              data: data.targetList[i],
              isSelected: i == data.selectedTargetIndex,
              onTap: onTargetTap == null ? null : () => onTargetTap!(i),
            ),
        ],
      ),
      const FsDivider(type: FsDividerType.thin),
      Text(data.periodTitleText, style: title),
      Row(
        children: [
          for (var i = 0; i < data.periodList.length; i++) ...[
            if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
            CompetitionChoiceChip(
              text: data.periodList[i],
              isSelected: i == data.selectedPeriodIndex,
              onTap: onPeriodTap == null ? null : () => onPeriodTap!(i),
            ),
          ],
        ],
      ),
      FsDropdownUnderline(
        placeholder: data.periodPlaceholderText,
        value: data.periodValueText,
        onTap: onPeriodDropdownTap,
      ),
      Text(data.categoryTitleText, style: title),
      Wrap(
        spacing: FsSpacing.gapContentsMd,
        runSpacing: FsSpacing.gapContentsMd,
        children: [
          for (var i = 0; i < data.categoryList.length; i++)
            CompetitionChoiceChip(
              text: data.categoryList[i],
              isSelected: i == data.selectedCategoryIndex,
              onTap: onCategoryTap == null ? null : () => onCategoryTap!(i),
            ),
        ],
      ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            titleText: data.titleText,
            hasIconRight1st: false,
            hasIconRight2nd: false,
            onIconLeft: onBackTap,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) const SizedBox(height: FsSpacing.gapContents2xl),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
          CompetitionBottomBar(
            child: FsButton(btnText: data.saveText, onTap: onSaveTap),
          ),
        ],
      ),
    );
  }
}

class _TargetRow extends StatelessWidget {
  const _TargetRow({required this.data, required this.isSelected, this.onTap});

  final ExportTargetData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContents2xs,
        ),
        child: Row(
          children: [
            FsRadio(state: isSelected ? FsCheckState.on : FsCheckState.off),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.titleText,
                    style: FsTypography.regularH8.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.subText,
                    style: FsTypography.mediumC1.copyWith(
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
