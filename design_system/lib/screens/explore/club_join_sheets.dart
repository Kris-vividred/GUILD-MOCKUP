import 'package:flutter/material.dart';

import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/popup/fs_popup.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';
import 'contents/club_detail_parts.dart';

/// A2-1 가입 신청 확인 시트에 보이는 값 (화면 뷰 약속).
class JoinConfirmSheetData {
  const JoinConfirmSheetData({
    required this.titleText,
    required this.clubName,
    required this.infoText,
    required this.summaryRowList,
    required this.noticeText,
    required this.cancelText,
    required this.confirmText,
  });

  /// 예: '봉은사로 퇴근골프에 가입할까요?'
  final String titleText;
  final String clubName;

  /// 예: '서울 · 멤버 15/30'
  final String infoText;

  /// 요약 박스 — 지금 소속 · 대표 클럽
  final List<InfoRowData> summaryRowList;
  final String noticeText;
  final String cancelText;

  /// 바로 가입 · 가입 신청
  final String confirmText;
}

/// A2-1 가입 신청 확인 시트 — 시안 27:199.
class JoinConfirmSheet extends StatelessWidget {
  const JoinConfirmSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final JoinConfirmSheetData data;
  final VoidCallback? onCloseTap;
  final VoidCallback? onCancelTap;
  final VoidCallback? onConfirmTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      buttonCount: 2,
      cancelBtnText: data.cancelText,
      buttonText: data.confirmText,
      onCancelBtnPressed: onCancelTap,
      onButtonPressed: onConfirmTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const EmblemPlaceholder(size: 40),
              const SizedBox(width: FsSpacing.gapContentsXl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.clubName,
                      style: FsTypography.boldH6.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                    const SizedBox(height: FsSpacing.gapContentsXs),
                    Text(
                      data.infoText,
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: FsSpacing.paddingContentsMd,
              vertical: FsSpacing.paddingContents3xs,
            ),
            decoration: BoxDecoration(
              color: FsColors.surfaceSecondary,
              borderRadius: BorderRadius.circular(FsRadius.md),
            ),
            child: InfoTable(rowList: data.summaryRowList),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            data.noticeText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// A2-C 가입 신청 취소 확인에 보이는 값.
class CancelRequestPopupData {
  const CancelRequestPopupData({
    required this.titleText,
    required this.cancelText,
    required this.confirmText,
  });

  final String titleText;
  final String cancelText;

  /// '신청 취소'
  final String confirmText;
}

/// A2-C 가입 신청 취소 확인 — 시안 41:643 다이얼로그 107:11550.
class CancelRequestPopup extends StatelessWidget {
  const CancelRequestPopup({
    super.key,
    required this.data,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final CancelRequestPopupData data;
  final VoidCallback? onCancelTap;
  final VoidCallback? onConfirmTap;

  @override
  Widget build(BuildContext context) {
    return FsPopup(
      title: data.titleText,
      hasContainer: false,
      hasDescription: false,
      hasContents: false,
      cancelText: data.cancelText,
      confirmText: data.confirmText,
      onCancel: onCancelTap,
      onConfirm: onConfirmTap,
    );
  }
}
