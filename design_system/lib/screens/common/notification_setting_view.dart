import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/toggle/fs_toggle.dart';
import '../../theme/fs_tokens.dart';

/// B3-1 알림 설정에 보이는 값 (화면 뷰 약속).
class NotificationSettingViewData {
  const NotificationSettingViewData({
    required this.titleText,
    required this.switchTitleText,
    required this.switchDescriptionText,
    required this.isAlarmOn,
    required this.receiveTitleText,
    required this.receiveList,
    required this.noteText,
  });

  final String titleText;
  final String switchTitleText;
  final String switchDescriptionText;
  final bool isAlarmOn;
  final String receiveTitleText;
  final List<String> receiveList;
  final String noteText;
}

/// B3-1 알림 설정 — 시안 Wireframe 18:2311.
class NotificationSettingView extends StatelessWidget {
  const NotificationSettingView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onAlarmChanged,
  });

  final NotificationSettingViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<bool>? onAlarmChanged;

  @override
  Widget build(BuildContext context) {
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
                  Container(
                    padding: const EdgeInsets.only(
                      top: FsSpacing.paddingContents3xs,
                      bottom: FsSpacing.paddingContentsMd,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: FsColors.borderSecondary,
                          width: FsStroke.default_,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.switchTitleText,
                                style: FsTypography.boldH6.copyWith(
                                  color: FsColors.contentsPrimary,
                                ),
                              ),
                              const SizedBox(height: FsSpacing.gapContentsXs),
                              Text(
                                data.switchDescriptionText,
                                style: FsTypography.mediumC1.copyWith(
                                  color: FsColors.contentsSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: FsSpacing.gapContents2xl),
                        FsToggleDefault(
                          state: data.isAlarmOn
                              ? FsToggleOnOff.on
                              : FsToggleOnOff.off,
                          onChange: onAlarmChanged == null
                              ? null
                              : (v) => onAlarmChanged!(v == FsToggleOnOff.on),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContents2xl),
                  Text(
                    data.receiveTitleText,
                    style: FsTypography.boldH6.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  for (final text in data.receiveList) ...[
                    const SizedBox(height: FsSpacing.gapContents2xl),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: Center(
                            child: SvgPicture.asset(
                              FsAssets.checkMarkThin,
                              width: 14,
                              height: 14,
                              colorFilter: const ColorFilter.mode(
                                FsColors.contentsPrimary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: FsSpacing.gapContentsLg),
                        Expanded(
                          child: Text(
                            text,
                            style: FsTypography.regularH11.copyWith(
                              color: FsColors.contentsPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: FsSpacing.gapContents2xl),
                  Text(
                    data.noteText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
