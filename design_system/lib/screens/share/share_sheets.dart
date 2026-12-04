import 'package:flutter/material.dart';

import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/button/fs_button.dart';
import '../../components/checkbox/fs_checkbox.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';

/// G1 신고하기 시트에 보이는 값 (화면 뷰 약속).
class ReportSheetData {
  const ReportSheetData({
    required this.titleText,
    required this.targetText,
    required this.questionText,
    required this.reasonList,
    this.selectedReasonIndex,
    required this.inputPlaceholderText,
    this.inputMaxLength,
    required this.noticeText,
    required this.cancelText,
    required this.confirmText,
  });

  final String titleText;

  /// 예: '대상: 봉은사로 퇴근골프 (클럽)'
  final String targetText;
  final String questionText;

  /// 욕설·비하 · 광고·도배 · 사칭 · 기타
  final List<String> reasonList;

  /// null — 아직 고르지 않음
  final int? selectedReasonIndex;
  final String inputPlaceholderText;

  /// G1-M — 입력란 아래 '0/60' 글자 수. null이면 글자 수 없음 (G1 · G1-N)
  final int? inputMaxLength;
  final String noticeText;
  final String cancelText;
  final String confirmText;
}

/// G1 신고하기 시트 — 시안 27:370 (시트 210:6503).
class ReportSheet extends StatelessWidget {
  const ReportSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onReasonTap,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final ReportSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onReasonTap;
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
          Text(
            data.targetText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            data.questionText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          for (var i = 0; i < data.reasonList.length; i++)
            GestureDetector(
              onTap: onReasonTap == null ? null : () => onReasonTap!(i),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: FsSpacing.paddingContents2xs,
                ),
                child: Row(
                  children: [
                    FsRadio(
                      state: i == data.selectedReasonIndex
                          ? FsCheckState.on
                          : FsCheckState.off,
                    ),
                    const SizedBox(width: FsSpacing.gapContentsXl),
                    Expanded(
                      child: Text(
                        data.reasonList[i],
                        style: FsTypography.regularH8.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          FsInputDefault(
            hasLabel: false,
            textPlaceholder: data.inputPlaceholderText,
            hasErase: false,
            hasFoot: data.inputMaxLength != null,
            hasMessage: false,
            maxLength: data.inputMaxLength ?? 12,
            count: data.inputMaxLength == null
                ? null
                : '0/${data.inputMaxLength}',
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

/// G2 공유 시트에 보이는 값 (화면 뷰 약속).
class ShareSheetData {
  const ShareSheetData({
    required this.titleText,
    required this.clubName,
    required this.introText,
    required this.previewNoticeText,
    required this.copyLinkText,
    required this.linkText,
    required this.guestNoticeText,
    required this.primaryText,
  });

  final String titleText;
  final String clubName;
  final String introText;

  /// '카카오톡에는 이 카드가 미리보기로 보여요'
  final String previewNoticeText;
  final String copyLinkText;

  /// 공유 주소
  final String linkText;
  final String guestNoticeText;

  /// 아래 초록 버튼 — 시안 문구 '추가 가입' (결정 필요)
  final String primaryText;
}

/// G2 공유 시트 — 시안 28:8 (시트 210:6600).
class ShareSheet extends StatelessWidget {
  const ShareSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onCopyLinkTap,
    this.onPrimaryTap,
  });

  final ShareSheetData data;
  final VoidCallback? onCloseTap;
  final VoidCallback? onCopyLinkTap;
  final VoidCallback? onPrimaryTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      buttonText: data.primaryText,
      onButtonPressed: onPrimaryTap,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
            decoration: BoxDecoration(
              border: Border.all(
                color: FsColors.borderSecondary,
                width: FsStroke.default_,
              ),
              borderRadius: BorderRadius.circular(FsRadius.lg),
            ),
            child: Row(
              children: [
                const EmblemPlaceholder(size: 44),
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
                        data.introText,
                        style: FsTypography.mediumC1.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            data.previewNoticeText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          // 시안 링크 복사 — 흰 바탕 · 얇은 테두리 · 아이콘(calendar) 54
          FsButton(
            type: FsButtonType.withIcon,
            color: FsButtonColor.white,
            btnText: data.copyLinkText,
            onTap: onCopyLinkTap,
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            data.linkText,
            style: FsTypography.regularC3L13.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            data.guestNoticeText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
