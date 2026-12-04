import 'package:flutter/material.dart';

import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/checkbox/fs_checkbox.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/divider/fs_divider.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../competition/contents/competition_parts.dart';
import '../member/contents/member_parts.dart';

/// 바꿀 수 있는 클럽 한 줄.
class PrimaryClubOptionData {
  const PrimaryClubOptionData({required this.clubName, required this.roleText});

  final String clubName;

  /// '멤버' · '운영진'
  final String roleText;
}

/// F4 대표 클럽 바꾸기에 보이는 값 (화면 뷰 약속).
class PrimaryClubViewData {
  const PrimaryClubViewData({
    required this.titleText,
    required this.guideText,
    required this.currentLabelText,
    required this.currentClubName,
    required this.currentBadgeText,
    this.reservedText,
    this.reservedCancelText,
    required this.optionLabelText,
    required this.optionList,
    this.selectedOptionIndex,
    required this.effectText,
    required this.noticeText,
    required this.submitText,
    this.toastText,
  });

  /// '대표 클럽'
  final String titleText;

  /// '대표 클럽에 내 일반 라운드와 활동 점수가 쌓여요. …'
  final String guideText;

  /// '지금 대표 클럽' · 클럽 이름 · '대표'
  final String currentLabelText;
  final String currentClubName;
  final String currentBadgeText;

  /// F4-R 신청 뒤 — 변경 신청 상자 '12월 1일부터 판교 이글스'.
  /// 값이 있으면 고르기 · 안내 · 아래 버튼 대신 이 상자만 보인다.
  final String? reservedText;

  /// 상자 오른쪽 '신청 취소'
  final String? reservedCancelText;

  /// '바꿀 클럽 선택'
  final String optionLabelText;
  final List<PrimaryClubOptionData> optionList;

  /// null — 아직 고르지 않음 (버튼 꺼짐)
  final int? selectedOptionIndex;

  /// '12월 1일부터 바뀌어요. 11월 기록은 강남 버디클럽에 그대로 남아요.'
  final String effectText;

  /// '대표 클럽 변경은 한 달에 한 번 신청할 수 있어요.'
  final String noticeText;

  /// '변경 신청'
  final String submitText;
  final String? toastText;
}

/// F4 대표 클럽 바꾸기 — 시안 19:1052 · F4-R 변경 신청 후 44:396.
class PrimaryClubView extends StatelessWidget {
  const PrimaryClubView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onOptionTap,
    this.onSubmitTap,
    this.onReservedCancelTap,
  });

  final PrimaryClubViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onOptionTap;
  final VoidCallback? onSubmitTap;

  /// F4-R '신청 취소' — F4-C 확인창으로 간다.
  final VoidCallback? onReservedCancelTap;

  @override
  Widget build(BuildContext context) {
    final secondary = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    final selected = data.selectedOptionIndex;
    final isReserved = data.reservedText != null;
    final children = <Widget>[
      Text(
        data.guideText,
        style: FsTypography.regularH11.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Text(data.currentLabelText, style: secondary),
      Row(
        children: [
          const CirclePlaceholder(size: 32, text: '엠'),
          const SizedBox(width: FsSpacing.gapContents2xl),
          Expanded(
            child: Text(
              data.currentClubName,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
          FsBadge(color: FsBadgeColor.grey300, text: data.currentBadgeText),
        ],
      ),
      const FsDivider(type: FsDividerType.thin),
      if (isReserved)
        _ReservedBox(
          text: data.reservedText!,
          cancelText: data.reservedCancelText ?? '',
          onCancelTap: onReservedCancelTap,
        )
      else ...[
        Text(data.optionLabelText, style: secondary),
        for (var i = 0; i < data.optionList.length; i++)
          GestureDetector(
            onTap: onOptionTap == null ? null : () => onOptionTap!(i),
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                FsRadio(
                  state: i == selected ? FsCheckState.on : FsCheckState.off,
                ),
                const SizedBox(width: FsSpacing.gapContents2xl),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            data.optionList[i].clubName,
                            style:
                                (i == selected
                                        ? FsTypography.boldH6
                                        : FsTypography.regularH8)
                                    .copyWith(color: FsColors.contentsPrimary),
                          ),
                        ],
                      ),
                      const SizedBox(height: FsSpacing.gapContentsXs),
                      Text(data.optionList[i].roleText, style: secondary),
                    ],
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContents2xl),
                const CirclePlaceholder(size: 32, text: '엠'),
              ],
            ),
          ),
        Text(
          data.effectText,
          style: FsTypography.regularH11.copyWith(
            color: FsColors.contentsPrimary,
          ),
        ),
        Text(data.noticeText, style: secondary),
      ],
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
                        if (i > 0)
                          const SizedBox(height: FsSpacing.gapContents2xl),
                        children[i],
                      ],
                    ],
                  ),
                ),
              ),
              if (!isReserved)
                CompetitionBottomBar(
                  child: FsButton(
                    size: FsButtonSize.sm,
                    // 시안: 고르기 전에는 회색(꺼짐) 버튼
                    color: selected == null
                        ? FsButtonColor.grey
                        : FsButtonColor.primary,
                    btnText: data.submitText,
                    onTap: selected == null ? null : onSubmitTap,
                  ),
                ),
            ],
          ),
          if (data.toastText != null)
            Positioned(
              left: FsSpacing.paddingContentsMd,
              right: FsSpacing.paddingContentsMd,
              // 아래 버튼이 있으면 그 위, 없으면 화면 아래 40
              bottom: FsSpacing.paddingScreenBottom + (isReserved ? 0 : 70),
              child: FsToast(textNotice: data.toastText!),
            ),
        ],
      ),
    );
  }
}

/// F4-R 변경 신청 상자 — gray/50 바탕 · gray/200 테두리 1 · 안쪽 12 ·
/// 둥글기 md (시안 44:427).
class _ReservedBox extends StatelessWidget {
  const _ReservedBox({
    required this.text,
    required this.cancelText,
    this.onCancelTap,
  });

  final String text;
  final String cancelText;
  final VoidCallback? onCancelTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          GestureDetector(
            onTap: onCancelTap,
            behavior: HitTestBehavior.opaque,
            child: Text(
              cancelText,
              style: FsTypography.regularH11.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
