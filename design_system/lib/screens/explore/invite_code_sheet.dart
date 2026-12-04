import 'package:flutter/material.dart';

import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/button/fs_button.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';

/// A4 · A4-L 초대 코드 시트가 보여 주는 클럽 미리보기.
class InviteClubPreviewData {
  const InviteClubPreviewData({required this.clubName, required this.infoText});

  final String clubName;

  /// 예: '경남 · 멤버 16/50 · 아지트 가야스크린골프'
  final String infoText;
}

/// A4 · A4-L 초대 코드 시트에 보이는 값 (화면 뷰 약속).
class InviteCodeSheetData {
  const InviteCodeSheetData({
    required this.titleText,
    required this.guideText,
    required this.codePlaceholderText,
    required this.confirmText,
    this.noticeText,
    this.preview,
    this.primaryText,
  });

  final String titleText;

  /// '운영진에게 받은 초대 코드를 입력해 주세요.'
  final String guideText;
  final String codePlaceholderText;

  /// 입력란 옆 '확인'
  final String confirmText;

  /// A4 — 아래 안내 두 줄. 미리보기가 뜨면 없음.
  final String? noticeText;

  /// A4-L — 코드가 맞을 때 보이는 클럽 카드
  final InviteClubPreviewData? preview;

  /// A4-L 아래 초록 버튼 — '가입하기' · '이미 가입한 클럽이에요 · 홈으로'
  final String? primaryText;
}

/// A4 초대 코드로 가입 시트 — 시안 28:320 (시트 197:7388).
/// A4-L 초대 링크로 진입 — 시안 28:371 (시트 197:7267). 같은 시트에
/// 클럽 미리보기와 아래 버튼이 붙은 상태다.
class InviteCodeSheet extends StatelessWidget {
  const InviteCodeSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onConfirmTap,
    this.onPrimaryTap,
  });

  final InviteCodeSheetData data;
  final VoidCallback? onCloseTap;
  final VoidCallback? onConfirmTap;
  final VoidCallback? onPrimaryTap;

  @override
  Widget build(BuildContext context) {
    final preview = data.preview;
    final primaryText = data.primaryText;
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      hasBottomBtn: primaryText != null,
      buttonText: primaryText ?? '',
      onButtonPressed: onPrimaryTap,
      // 시안 contents 슬롯 — 위 20 · 아래 30 (허브 시트에는 아직 없음)
      content: Padding(
        padding: const EdgeInsets.only(
          top: FsSpacing.paddingContainerSm,
          bottom: FsSpacing.paddingContainerMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              data.guideText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsXl),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: FsInputDefault(
                    hasLabel: false,
                    textPlaceholder: data.codePlaceholderText,
                    hasErase: false,
                    hasFoot: false,
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContentsLg),
                FsButton(
                  size: FsButtonSize.sm,
                  type: FsButtonType.line,
                  btnText: data.confirmText,
                  onTap: onConfirmTap,
                ),
              ],
            ),
            if (data.noticeText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsXl),
              Text(
                data.noticeText!,
                style: FsTypography.mediumC1.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ],
            if (preview != null) ...[
              const SizedBox(height: FsSpacing.gapContentsXl),
              _PreviewCard(data: preview),
            ],
          ],
        ),
      ),
    );
  }
}

/// 클럽 미리보기 카드 — 시안 197:7369 (A2-1 · G2 카드와 같은 생김).
class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.data});

  final InviteClubPreviewData data;

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
