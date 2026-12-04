import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/divider/fs_divider.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../components/toggle/fs_toggle.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';

/// 지난 공지 한 줄.
class PastNoticeData {
  const PastNoticeData({
    required this.titleText,
    required this.metaText,
    required this.menuTextList,
  });

  final String titleText;

  /// '11/6 · 김마스터'
  final String metaText;

  /// '…' 메뉴 — 고정 공지: 수정 · 고정 해제 · 삭제 / 그 밖: 수정 · 홈 맨 위에 고정 · 삭제
  final List<String> menuTextList;
}

/// F5 공지 쓰기 · 공지 관리에 보이는 값 (화면 뷰 약속).
class NoticeWriteViewData {
  const NoticeWriteViewData({
    required this.titleText,
    required this.postText,
    required this.titlePlaceholderText,
    required this.bodyPlaceholderText,
    required this.maxLength,
    required this.pinText,
    this.isPinned = false,
    required this.alertText,
    required this.pastTitleText,
    required this.pastNoticeList,
    this.openMenuIndex,
    this.toastText,
  });

  /// 아래 토스트 — '공지를 삭제했어요' (F5-X)
  final String? toastText;

  final String titleText;

  /// 앱바 오른쪽 '올리기'
  final String postText;
  final String titlePlaceholderText;
  final String bodyPlaceholderText;

  /// 본문 최대 글자 수 (500)
  final int maxLength;

  /// '홈 맨 위에 고정'
  final String pinText;
  final bool isPinned;

  /// '올리면 멤버에게 "새 공지" 알림이 가요.'
  final String alertText;

  final String pastTitleText;
  final List<PastNoticeData> pastNoticeList;

  /// '…' 메뉴가 열린 줄 — null 이면 닫힘
  final int? openMenuIndex;
}

/// F5 공지 쓰기 / 공지 관리 — 시안 Wireframe 18:394.
class NoticeWriteView extends StatelessWidget {
  const NoticeWriteView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onPostTap,
    this.onPinChange,
    this.onMoreTap,
    this.onMenuItemTap,
  });

  final NoticeWriteViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onPostTap;
  final ValueChanged<bool>? onPinChange;

  /// 지난 공지 '…'
  final ValueChanged<int>? onMoreTap;

  /// (공지 줄, 메뉴 칸)
  final void Function(int noticeIndex, int menuIndex)? onMenuItemTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      FsInputDefault(
        hasLabel: false,
        textPlaceholder: data.titlePlaceholderText,
        hasErase: false,
        hasFoot: false,
      ),
      FsInputBox(
        hasLabel: false,
        placeholder: data.bodyPlaceholderText,
        maxLength: data.maxLength,
        count: '0/${data.maxLength}',
        // 시안 본문 상자 160
        height: 160,
      ),
      SizedBox(
        height: 48,
        child: Row(
          children: [
            Expanded(
              child: Text(
                data.pinText,
                style: FsTypography.regularH5.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
            FsToggleDefault(
              state: data.isPinned ? FsToggleOnOff.on : FsToggleOnOff.off,
              onChange: onPinChange == null
                  ? null
                  : (s) => onPinChange!(s == FsToggleOnOff.on),
            ),
          ],
        ),
      ),
      Text(
        data.alertText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Text(
        data.pastTitleText,
        style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < data.pastNoticeList.length; i++) ...[
            if (i > 0) const FsDivider(type: FsDividerType.thin),
            _PastNoticeRow(
              data: data.pastNoticeList[i],
              onMoreTap: onMoreTap == null ? null : () => onMoreTap!(i),
            ),
            if (data.openMenuIndex == i)
              Align(
                alignment: Alignment.centerRight,
                child: _MoreMenu(
                  textList: data.pastNoticeList[i].menuTextList,
                  onTap: onMenuItemTap == null
                      ? null
                      : (m) => onMenuItemTap!(i, m),
                ),
              ),
          ],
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
            hasBtnText: true,
            btnText: data.postText,
            onIconLeft: onBackTap,
            onBtnText: onPostTap,
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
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
                if (data.toastText != null)
                  Positioned(
                    // 허브 토스트 자리 — 아래 40 · 좌우 12
                    left: FsSpacing.paddingContentsMd,
                    right: FsSpacing.paddingContentsMd,
                    bottom: FsSpacing.paddingScreenBottom,
                    child: FsToast(textNotice: data.toastText!),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PastNoticeRow extends StatelessWidget {
  const _PastNoticeRow({required this.data, this.onMoreTap});

  final PastNoticeData data;
  final VoidCallback? onMoreTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: FsSpacing.paddingContentsXs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.titleText,
                  style: FsTypography.boldH6.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
                const SizedBox(height: FsSpacing.gapContentsXs),
                Text(
                  data.metaText,
                  style: FsTypography.mediumC1.copyWith(
                    color: FsColors.contentsSecondary,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onMoreTap,
            behavior: HitTestBehavior.opaque,
            child: Text(
              '…',
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// '…' 팝업 메뉴 — 흰 카드 · 테두리 · 그림자 (시안 380:6140).
class _MoreMenu extends StatelessWidget {
  const _MoreMenu({required this.textList, this.onTap});

  final List<String> textList;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        FsSpacing.paddingContentsSm,
        FsSpacing.paddingContentsMd,
        FsSpacing.paddingContents2xl,
        FsSpacing.paddingContentsMd,
      ),
      decoration: BoxDecoration(
        color: FsColors.backgroundPrimary,
        border: Border.all(
          color: FsColors.borderPrimary,
          width: FsStroke.default_,
        ),
        // 시안 radius 10 · 그림자 0 4 7 6% (토큰 대기)
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            offset: Offset(0, 4),
            blurRadius: 7,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < textList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsLg),
            GestureDetector(
              onTap: onTap == null ? null : () => onTap!(i),
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(FsAssets.userSolid12, width: 12, height: 12),
                  const SizedBox(width: FsSpacing.gapContentsMd),
                  Text(
                    textList[i],
                    style: FsTypography.mediumC1.copyWith(
                      color: FsRawColors.grey800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
