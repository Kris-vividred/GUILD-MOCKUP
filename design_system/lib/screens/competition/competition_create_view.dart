import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/checkbox/fs_checkbox.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';
import 'contents/competition_parts.dart';

/// 환경 드롭다운 한 칸 — '바람' · '바람 없음'.
class CompetitionOptionData {
  const CompetitionOptionData({
    required this.labelText,
    required this.valueText,
  });

  final String labelText;
  final String valueText;
}

/// 매장 라디오 한 줄 — '가야스크린골프' (+ '아지트' 배지).
class CompetitionStoreData {
  const CompetitionStoreData({required this.nameText, this.badgeText});

  final String nameText;
  final String? badgeText;
}

/// D4 대회 개설에 보이는 값 (화면 뷰 약속).
class CompetitionCreateViewData {
  const CompetitionCreateViewData({
    required this.titleText,
    required this.quotaText,
    required this.nameTitleText,
    required this.nameSubText,
    required this.namePlaceholderText,
    required this.nameCountText,
    required this.periodTitleText,
    required this.periodSubText,
    required this.startDateText,
    required this.endDateText,
    required this.courseTitleText,
    required this.courseText,
    required this.holeList,
    required this.selectedHoleIndex,
    required this.modeTitleText,
    required this.modeList,
    required this.selectedModeIndex,
    required this.envTitleText,
    required this.envList,
    required this.playCountTitleText,
    required this.playCountSubText,
    required this.playCountText,
    required this.storeTitleText,
    required this.storeSubText,
    required this.storeList,
    required this.selectedStoreIndex,
    this.storeGuideText,
    this.storeNoticeText,
    required this.awardTitleText,
    required this.awardList,
    this.selectedAwardIndexList = const [],
    required this.targetTitleText,
    required this.targetText,
    this.targetNoticeText,
    required this.nextText,
    this.isNextEnabled = false,
  });

  final String titleText;

  /// 맨 위 회색 상자 — '이번 달 일반 대회 2/4회 · …'
  final String quotaText;

  final String nameTitleText;
  final String nameSubText;
  final String namePlaceholderText;

  /// '0/20'
  final String nameCountText;

  final String periodTitleText;
  final String periodSubText;
  final String startDateText;
  final String endDateText;

  final String courseTitleText;
  final String courseText;

  /// 9홀 · 18홀
  final List<String> holeList;
  final int selectedHoleIndex;

  final String modeTitleText;

  /// 스트로크 · 신페리오
  final List<String> modeList;
  final int selectedModeIndex;

  final String envTitleText;

  /// 바람 · 그린 난이도 · 멀리건
  final List<CompetitionOptionData> envList;

  final String playCountTitleText;
  final String playCountSubText;

  /// '3회'
  final String playCountText;

  final String storeTitleText;
  final String storeSubText;
  final List<CompetitionStoreData> storeList;
  final int selectedStoreIndex;

  /// 아지트를 고르면 보이는 회색 안내 (없으면 null)
  final String? storeGuideText;

  /// '참가하는 사람은 입장할 때 동의하고 …' — 대회 수정(D4-E)은 없음
  final String? storeNoticeText;

  final String awardTitleText;

  /// 메달리스트 · 롱기스트 · 니어리스트 — 여러 개 고를 수 있다
  final List<String> awardList;
  final List<int> selectedAwardIndexList;

  final String targetTitleText;
  final String targetText;

  /// 참가 대상 아래 회색 안내 — 대회 수정(D4-E)은 없음
  final String? targetNoticeText;

  /// 아래 '다음'
  final String nextText;

  /// 다 채우기 전에는 연초록(비활성)
  final bool isNextEnabled;
}

/// D4 대회 개설 — 시안 Wireframe 19:611.
class CompetitionCreateView extends StatelessWidget {
  const CompetitionCreateView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onStartDateTap,
    this.onEndDateTap,
    this.onCourseTap,
    this.onHoleTap,
    this.onModeTap,
    this.onEnvTap,
    this.onPlayCountMinusTap,
    this.onPlayCountPlusTap,
    this.onStoreTap,
    this.onAwardTap,
    this.onNextTap,
  });

  final CompetitionCreateViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onStartDateTap;
  final VoidCallback? onEndDateTap;
  final VoidCallback? onCourseTap;
  final ValueChanged<int>? onHoleTap;
  final ValueChanged<int>? onModeTap;
  final ValueChanged<int>? onEnvTap;
  final VoidCallback? onPlayCountMinusTap;
  final VoidCallback? onPlayCountPlusTap;
  final ValueChanged<int>? onStoreTap;
  final ValueChanged<int>? onAwardTap;
  final VoidCallback? onNextTap;

  @override
  Widget build(BuildContext context) {
    final body = FsTypography.regularH8.copyWith(
      color: FsColors.contentsPrimary,
    );
    final sections = <Widget>[
      CompetitionGuideBox(text: data.quotaText),
      _Field(
        titleText: data.nameTitleText,
        subText: data.nameSubText,
        child: FsInputDefault(
          hasLabel: false,
          textPlaceholder: data.namePlaceholderText,
          hasErase: false,
          hasMessage: false,
          count: data.nameCountText,
          maxLength: 20,
        ),
      ),
      _Field(
        titleText: data.periodTitleText,
        subText: data.periodSubText,
        child: Row(
          children: [
            Expanded(
              child: _DateBox(text: data.startDateText, onTap: onStartDateTap),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Text('~', style: body),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Expanded(
              child: _DateBox(text: data.endDateText, onTap: onEndDateTap),
            ),
          ],
        ),
      ),
      _Field(
        titleText: data.courseTitleText,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FsDropdownUnderline(
              placeholder: data.courseText,
              onTap: onCourseTap,
            ),
            const SizedBox(height: FsSpacing.gapContentsLg),
            _chips(data.holeList, [data.selectedHoleIndex], onHoleTap),
          ],
        ),
      ),
      _Field(
        titleText: data.modeTitleText,
        child: _chips(data.modeList, [data.selectedModeIndex], onModeTap),
      ),
      _Field(
        titleText: data.envTitleText,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.envList.length; i++) ...[
              if (i > 0) const SizedBox(height: FsSpacing.gapContentsLg),
              FsDropdownBox(
                label: data.envList[i].labelText,
                contents: data.envList[i].valueText,
                onTap: onEnvTap == null ? null : () => onEnvTap!(i),
              ),
            ],
          ],
        ),
      ),
      Row(
        children: [
          Expanded(
            child: _Title(
              titleText: data.playCountTitleText,
              subText: data.playCountSubText,
            ),
          ),
          _StepButton(asset: FsAssets.minusThin, onTap: onPlayCountMinusTap),
          const SizedBox(width: FsSpacing.gapContents3xl),
          Text(
            data.playCountText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContents3xl),
          _StepButton(asset: FsAssets.plusThin, onTap: onPlayCountPlusTap),
        ],
      ),
      _Field(
        titleText: data.storeTitleText,
        subText: data.storeSubText,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.storeList.length; i++) ...[
              if (i > 0) const SizedBox(height: FsSpacing.gapContentsSm),
              _StoreRow(
                data: data.storeList[i],
                isSelected: i == data.selectedStoreIndex,
                onTap: onStoreTap == null ? null : () => onStoreTap!(i),
              ),
            ],
            if (data.storeGuideText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsSm),
              CompetitionGuideBox(text: data.storeGuideText!),
            ],
            if (data.storeNoticeText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsSm),
              Text(
                data.storeNoticeText!,
                style: FsTypography.boldC0L12.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
      _Field(
        titleText: data.awardTitleText,
        child: _chips(data.awardList, data.selectedAwardIndexList, onAwardTap),
      ),
      _Field(
        titleText: data.targetTitleText,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              data.targetText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            if (data.targetNoticeText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsLg),
              Text(
                data.targetNoticeText!,
                style: FsTypography.mediumC1.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ],
          ],
        ),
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
                  for (var i = 0; i < sections.length; i++) ...[
                    if (i > 0) const SizedBox(height: FsSpacing.gapContainerSm),
                    sections[i],
                  ],
                ],
              ),
            ),
          ),
          CompetitionBottomBar(
            child: FsButton(
              state: data.isNextEnabled
                  ? FsButtonState.enable
                  : FsButtonState.disable,
              btnText: data.nextText,
              onTap: onNextTap,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chips(
    List<String> textList,
    List<int> selectedList,
    ValueChanged<int>? onTap,
  ) => Wrap(
    spacing: FsSpacing.gapContentsLg,
    runSpacing: FsSpacing.gapContentsLg,
    children: [
      for (var i = 0; i < textList.length; i++)
        CompetitionChoiceChip(
          text: textList[i],
          isSelected: selectedList.contains(i),
          onTap: onTap == null ? null : () => onTap(i),
        ),
    ],
  );
}

/// 항목 제목 — 굵은 글 + 회색 작은 글 (시안 19:506).
class _Title extends StatelessWidget {
  const _Title({required this.titleText, this.subText});

  final String titleText;
  final String? subText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          titleText,
          style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
        ),
        if (subText != null) ...[
          const SizedBox(width: FsSpacing.gapContentsLg),
          Flexible(
            child: Text(
              subText!,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// 항목 — 제목 줄 아래 8 띄우고 입력 (시안 19:507 등).
class _Field extends StatelessWidget {
  const _Field({required this.titleText, this.subText, required this.child});

  final String titleText;
  final String? subText;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Title(titleText: titleText, subText: subText),
        const SizedBox(height: FsSpacing.gapContentsLg),
        child,
      ],
    );
  }
}

/// 날짜 칸 — 테두리 gray/200 · 높이 44 (시안 19:509).
class _DateBox extends StatelessWidget {
  const _DateBox({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // 시안 높이 44 (토큰 대기)
        height: 44,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
        ),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          border: Border.all(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Text(
          text,
          style: FsTypography.regularH8.copyWith(
            color: FsColors.contentsPrimary,
          ),
        ),
      ),
    );
  }
}

/// 참가 횟수 −/+ — 32 칸 안 아이콘 22 (시안 19:558).
class _StepButton extends StatelessWidget {
  const _StepButton({required this.asset, this.onTap});

  final String asset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 32,
        height: 32,
        child: Center(
          child: SvgPicture.asset(
            asset,
            width: 22,
            height: 22,
            colorFilter: const ColorFilter.mode(
              FsColors.contentsPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

/// 매장 라디오 줄 — 라디오 · 이름 · 배지 (시안 19:572).
class _StoreRow extends StatelessWidget {
  const _StoreRow({required this.data, this.isSelected = false, this.onTap});

  final CompetitionStoreData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContents3xs,
        ),
        child: Row(
          children: [
            FsRadio(state: isSelected ? FsCheckState.on : FsCheckState.off),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Text(
              data.nameText,
              style: FsTypography.regularH8.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            if (data.badgeText != null) ...[
              const SizedBox(width: FsSpacing.gapContentsLg),
              FsBadge(color: FsBadgeColor.grey300, text: data.badgeText!),
            ],
          ],
        ),
      ),
    );
  }
}
