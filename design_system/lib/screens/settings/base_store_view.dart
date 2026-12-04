import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../competition/contents/competition_parts.dart';

/// 아지트 매장 한 줄.
class BaseStoreData {
  const BaseStoreData({required this.name, required this.regionText});

  final String name;

  /// '경남'
  final String regionText;
}

/// F2 아지트에 보이는 값 (화면 뷰 약속).
class BaseStoreViewData {
  const BaseStoreViewData({
    required this.titleText,
    required this.currentLabelText,
    required this.current,
    this.reservedText,
    required this.descriptionText,
    required this.changeTitleText,
    required this.searchPlaceholderText,
    required this.storeList,
    this.selectedStoreIndex,
    required this.noticeText,
    required this.submitText,
    this.toastText,
  });

  /// '아지트'
  final String titleText;

  /// '지금 아지트'
  final String currentLabelText;
  final BaseStoreData current;

  /// F4-R · 신청 뒤 — 지금 아지트 상자 아래 '12월 1일부터 …' (없으면 null)
  final String? reservedText;

  /// '아지트 대회는 일반 대회와 별도로 …'
  final String descriptionText;

  /// '다른 매장으로 바꾸기'
  final String changeTitleText;
  final String searchPlaceholderText;
  final List<BaseStoreData> storeList;

  /// 고른 매장 — null이면 아래 버튼이 꺼진 회색
  final int? selectedStoreIndex;

  /// '아지트는 한 달에 한 번 바꿀 수 있어요.\n바꾸면 다음 달 1일부터 적용돼요.'
  final String noticeText;

  /// '아지트로 정하기'
  final String submitText;
  final String? toastText;
}

/// F2 아지트 — 시안 19:263.
class BaseStoreView extends StatelessWidget {
  const BaseStoreView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onStoreTap,
    this.onSubmitTap,
  });

  final BaseStoreViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onStoreTap;
  final VoidCallback? onSubmitTap;

  @override
  Widget build(BuildContext context) {
    final secondary = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    final selected = data.selectedStoreIndex;
    final children = <Widget>[
      Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
        decoration: BoxDecoration(
          color: FsColors.contentsMuted,
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(data.currentLabelText, style: secondary),
            const SizedBox(height: FsSpacing.gapContentsSm),
            Text(
              data.current.name,
              style: FsTypography.boldH4.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsSm),
            Text(data.current.regionText, style: secondary),
            if (data.reservedText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsSm),
              Text(
                data.reservedText!,
                style: FsTypography.boldC0L12.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
      Text(
        data.descriptionText,
        style: FsTypography.regularH11.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Text(
        data.changeTitleText,
        style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
      ),
      FsInputDefault(
        hasLabel: false,
        textPlaceholder: data.searchPlaceholderText,
        hasErase: false,
        hasFoot: false,
      ),
      Column(
        children: [
          for (var i = 0; i < data.storeList.length; i++)
            GestureDetector(
              onTap: onStoreTap == null ? null : () => onStoreTap!(i),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: FsSpacing.paddingContentsXs,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 28,
                      height: 28,
                      child: Center(
                        child: SvgPicture.asset(
                          FsAssets.shop3,
                          width: 22,
                          height: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: FsSpacing.gapContents2xl),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.storeList[i].name,
                            style:
                                (i == selected
                                        ? FsTypography.boldH6
                                        : FsTypography.regularH8)
                                    .copyWith(color: FsColors.contentsPrimary),
                          ),
                          const SizedBox(height: FsSpacing.gapContentsXs),
                          Text(data.storeList[i].regionText, style: secondary),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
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
              CompetitionBottomBar(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(data.noticeText, style: secondary),
                    const SizedBox(height: FsSpacing.gapContentsLg),
                    // 시안: 매장을 고르기 전에는 회색(꺼짐) 버튼
                    FsButton(
                      size: FsButtonSize.sm,
                      color: selected == null
                          ? FsButtonColor.grey
                          : FsButtonColor.primary,
                      btnText: data.submitText,
                      onTap: selected == null ? null : onSubmitTap,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (data.toastText != null)
            Positioned(
              left: FsSpacing.paddingContentsMd,
              right: FsSpacing.paddingContentsMd,
              bottom: FsSpacing.paddingScreenBottom + 100,
              child: FsToast(textNotice: data.toastText!),
            ),
        ],
      ),
    );
  }
}
