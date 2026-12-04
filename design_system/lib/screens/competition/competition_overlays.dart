import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/button/fs_button.dart';
import '../../components/divider/fs_divider.dart';
import '../../components/popup/fs_popup.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';

/// D2-C 대회 취소 확인에 보이는 값.
class CompetitionCancelPopupData {
  const CompetitionCancelPopupData({
    required this.titleText,
    required this.descriptionText,
    required this.cancelText,
    required this.confirmText,
  });

  /// '대회를 취소할까요?'
  final String titleText;
  final String descriptionText;
  final String cancelText;

  /// '대회 취소'
  final String confirmText;
}

/// D2-C 대회 취소 확인 — 시안 37:349 다이얼로그 116:6609.
class CompetitionCancelPopup extends StatelessWidget {
  const CompetitionCancelPopup({
    super.key,
    required this.data,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final CompetitionCancelPopupData data;
  final VoidCallback? onCancelTap;
  final VoidCallback? onConfirmTap;

  @override
  Widget build(BuildContext context) {
    return FsPopup(
      title: data.titleText,
      hasContents: false,
      description: data.descriptionText,
      cancelText: data.cancelText,
      confirmText: data.confirmText,
      onCancel: onCancelTap,
      onConfirm: onConfirmTap,
    );
  }
}

/// D3-S 대회 결과 공유 시트에 보이는 값.
class CompetitionShareSheetData {
  const CompetitionShareSheetData({
    required this.titleText,
    required this.cardTitleText,
    required this.cardSubText,
    required this.copyLinkText,
    required this.linkText,
    required this.inviteLinkText,
    required this.noticeText,
  });

  /// '공유하기'
  final String titleText;

  /// 미리보기 카드 — '11월 주중 번개'
  final String cardTitleText;

  /// '11/11 결과 확정'
  final String cardSubText;
  final String copyLinkText;

  /// 공유 주소
  final String linkText;

  /// '초대 링크 만들기'
  final String inviteLinkText;

  /// '멤버가 아닌 사람이 열면 …'
  final String noticeText;
}

/// D3-S 대회 결과 공유 시트 — 시안 37:441 (시트 209:6391).
class CompetitionShareSheet extends StatelessWidget {
  const CompetitionShareSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onCopyLinkTap,
    this.onInviteLinkTap,
  });

  final CompetitionShareSheetData data;
  final VoidCallback? onCloseTap;
  final VoidCallback? onCopyLinkTap;
  final VoidCallback? onInviteLinkTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
        decoration: BoxDecoration(
          border: Border.all(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              data.cardTitleText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsXs),
            Text(
              data.cardSubText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ),
      FsButton(
        size: FsButtonSize.md,
        btnText: data.copyLinkText,
        onTap: onCopyLinkTap,
      ),
      Text(
        data.linkText,
        style: FsTypography.regularC3L13.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      FsButton(
        size: FsButtonSize.md,
        type: FsButtonType.line,
        color: FsButtonColor.grey,
        btnText: data.inviteLinkText,
        onTap: onInviteLinkTap,
      ),
      Text(
        data.noticeText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    ];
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
        child: _gapColumn(children, FsSpacing.gapContents2xl),
      ),
    );
  }
}

/// 날짜 칸 상태 — 시안 calendarNumber (118:7020~7023).
enum CompetitionDayState { default_, today, selected, disabled }

/// D4-P 날짜 선택기에 보이는 값.
class CompetitionDatePickerData {
  const CompetitionDatePickerData({
    required this.captionText,
    required this.dateText,
    required this.monthText,
    required this.weekLabelList,
    required this.leadingBlankCount,
    required this.dayStateList,
    required this.cancelText,
    required this.confirmText,
  });

  /// '날짜 선택'
  final String captionText;

  /// '11월 13일 (금)'
  final String dateText;

  /// '2026년 11월 ▾'
  final String monthText;

  /// 일 · 월 · … · 토
  final List<String> weekLabelList;

  /// 1일 앞 빈칸 수 (일요일 시작)
  final int leadingBlankCount;

  /// 1일부터 말일까지 칸 상태
  final List<CompetitionDayState> dayStateList;
  final String cancelText;
  final String confirmText;
}

/// D4-P 날짜 선택기 — 시안 37:577 다이얼로그 37:830.
///
/// 허브 FsCalendar 는 칸 42 + 간격 4 (폭 318) 라 시안 다이얼로그(311) 안에
/// 들어가지 않아, 시안 칸 38 · 원 36 으로 따로 그린다.
class CompetitionDatePicker extends StatelessWidget {
  const CompetitionDatePicker({
    super.key,
    required this.data,
    this.onEditTap,
    this.onMonthTap,
    this.onPrevTap,
    this.onNextTap,
    this.onDayTap,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final CompetitionDatePickerData data;
  final VoidCallback? onEditTap;
  final VoidCallback? onMonthTap;
  final VoidCallback? onPrevTap;
  final VoidCallback? onNextTap;
  final ValueChanged<int>? onDayTap;
  final VoidCallback? onCancelTap;
  final VoidCallback? onConfirmTap;

  // 시안 칸 38 × 36 · 원 36 (토큰 대기)
  static const _cellWidth = 38.0;
  static const _cellHeight = 36.0;

  @override
  Widget build(BuildContext context) {
    final cells = <Widget>[
      for (var i = 0; i < data.leadingBlankCount; i++)
        const SizedBox(width: _cellWidth, height: _cellHeight),
      for (var d = 0; d < data.dayStateList.length; d++)
        _DayCell(
          number: '${d + 1}',
          state: data.dayStateList[d],
          onTap: onDayTap == null ? null : () => onDayTap!(d + 1),
        ),
    ];
    final rows = <Widget>[];
    for (var i = 0; i < cells.length; i += 7) {
      final end = (i + 7 < cells.length) ? i + 7 : cells.length;
      rows.add(Row(children: cells.sublist(i, end)));
    }
    final arrow = FsTypography.regularH5.copyWith(
      color: FsColors.contentsPrimary,
    );
    final action = FsTypography.boldH6.copyWith(
      color: FsColors.contentsPrimary,
    );
    return Material(
      color: Colors.transparent,
      child: Container(
        // 시안 다이얼로그 폭 311 (토큰 대기)
        width: 311,
        padding: const EdgeInsets.all(FsSpacing.paddingContents2xl),
        decoration: BoxDecoration(
          color: FsColors.surfacePrimary,
          borderRadius: BorderRadius.circular(FsRadius.xl),
        ),
        child: _gapColumn([
          Text(
            data.captionText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  data.dateText,
                  style: FsTypography.boldH1.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onEditTap,
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: Center(
                    child: SvgPicture.asset(
                      FsAssets.pencilThin,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const FsDivider(type: FsDividerType.thin),
          Row(
            children: [
              GestureDetector(
                onTap: onMonthTap,
                child: Text(data.monthText, style: action),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onPrevTap,
                child: Text('<', style: arrow),
              ),
              const SizedBox(width: FsSpacing.gapContents3xl),
              GestureDetector(
                onTap: onNextTap,
                child: Text('>', style: arrow),
              ),
            ],
          ),
          Column(
            children: [
              Row(
                children: [
                  for (final label in data.weekLabelList)
                    SizedBox(
                      width: _cellWidth,
                      height: 28,
                      child: Center(
                        child: Text(
                          label,
                          style: FsTypography.mediumC1.copyWith(
                            color: FsColors.contentsSecondary,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              ...rows,
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _TextButton(
                text: data.cancelText,
                style: action,
                onTap: onCancelTap,
              ),
              const SizedBox(width: FsSpacing.gapContentsLg),
              _TextButton(
                text: data.confirmText,
                style: action,
                onTap: onConfirmTap,
              ),
            ],
          ),
        ], FsSpacing.gapContents2xl),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.number, required this.state, this.onTap});

  final String number;
  final CompetitionDayState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      CompetitionDayState.selected => FsColors.contentsWhite,
      CompetitionDayState.today => FsColors.actionPrimary,
      CompetitionDayState.disabled => FsColors.contentsTertiary,
      CompetitionDayState.default_ => FsColors.contentsSecondary,
    };
    return GestureDetector(
      onTap: state == CompetitionDayState.disabled ? null : onTap,
      child: SizedBox(
        width: CompetitionDatePicker._cellWidth,
        height: CompetitionDatePicker._cellHeight,
        child: Center(
          child: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: state == CompetitionDayState.selected
                ? const BoxDecoration(
                    color: FsColors.actionPrimary,
                    shape: BoxShape.circle,
                  )
                : null,
            child: Text(
              number,
              style: FsTypography.boldH4.copyWith(color: color),
            ),
          ),
        ),
      ),
    );
  }
}

class _TextButton extends StatelessWidget {
  const _TextButton({required this.text, required this.style, this.onTap});

  final String text;
  final TextStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        // 시안 높이 41 (토큰 대기)
        height: 41,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsXl,
        ),
        alignment: Alignment.center,
        child: Text(text, style: style),
      ),
    );
  }
}

/// D4-M 코스 드롭다운 목록 — 시안 37:969 '팝업 목록 · 코스'.
class CompetitionOptionMenu extends StatelessWidget {
  const CompetitionOptionMenu({
    super.key,
    required this.optionList,
    this.selectedIndex,
    this.onOptionTap,
  });

  final List<String> optionList;

  /// 지금 고른 칸 — 회색 바탕
  final int? selectedIndex;
  final ValueChanged<int>? onOptionTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContents3xs,
        ),
        decoration: BoxDecoration(
          color: FsColors.surfacePrimary,
          border: Border.all(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
          borderRadius: BorderRadius.circular(FsRadius.sm),
          // 시안 그림자 (0, 4) blur 6 · 18% (토큰 대기)
          boxShadow: const [
            BoxShadow(
              color: Color(0x2E000000),
              offset: Offset(0, 4),
              blurRadius: 6,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < optionList.length; i++)
              GestureDetector(
                onTap: onOptionTap == null ? null : () => onOptionTap!(i),
                child: Container(
                  // 시안 줄 높이 44 (토큰 대기)
                  height: 44,
                  padding: const EdgeInsets.symmetric(
                    horizontal: FsSpacing.paddingContentsMd,
                  ),
                  alignment: Alignment.centerLeft,
                  color: i == selectedIndex ? FsColors.contentsMuted : null,
                  child: Text(
                    optionList[i],
                    style: FsTypography.regularH8.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 매장 한 줄 — '가야스크린골프' · '경남'.
class CompetitionStoreOptionData {
  const CompetitionStoreOptionData({
    required this.nameText,
    required this.regionText,
  });

  final String nameText;
  final String regionText;
}

/// D4-S 매장 고르기 시트에 보이는 값.
class CompetitionStoreSheetData {
  const CompetitionStoreSheetData({
    required this.titleText,
    required this.searchPlaceholderText,
    required this.placeholderText,
    required this.storeList,
  });

  /// '매장 선택'
  final String titleText;

  /// '매장 이름이나 지역으로 찾기'
  final String searchPlaceholderText;

  /// 매장 사진 자리 글 — '매장'
  final String placeholderText;
  final List<CompetitionStoreOptionData> storeList;
}

/// D4-S 매장 고르기 시트 — 시안 37:981 (시트 209:6454).
class CompetitionStoreSheet extends StatelessWidget {
  const CompetitionStoreSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onStoreTap,
  });

  final CompetitionStoreSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onStoreTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      hasBottomBtn: false,
      content: Padding(
        padding: const EdgeInsets.only(
          top: FsSpacing.paddingContainerSm,
          bottom: FsSpacing.paddingContainerMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FsInputDefault(
              hasLabel: false,
              textPlaceholder: data.searchPlaceholderText,
              hasErase: false,
              hasFoot: false,
            ),
            const SizedBox(height: FsSpacing.gapContents2xl),
            for (var i = 0; i < data.storeList.length; i++)
              GestureDetector(
                onTap: onStoreTap == null ? null : () => onStoreTap!(i),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  // 시안 줄 높이 52 (토큰 대기)
                  height: 52,
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: FsColors.contentsMuted,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          data.placeholderText,
                          style: FsTypography.regularC3L13.copyWith(
                            color: FsColors.contentsSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: FsSpacing.gapContents2xl),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.storeList[i].nameText,
                            style: FsTypography.regularH8.copyWith(
                              color: FsColors.contentsPrimary,
                            ),
                          ),
                          const SizedBox(height: FsSpacing.gapContentsXs),
                          Text(
                            data.storeList[i].regionText,
                            style: FsTypography.mediumC1.copyWith(
                              color: FsColors.contentsSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

Widget _gapColumn(List<Widget> children, double gap) => Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    for (var i = 0; i < children.length; i++) ...[
      if (i > 0) SizedBox(height: gap),
      children[i],
    ],
  ],
);
