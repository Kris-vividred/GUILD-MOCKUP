import 'package:flutter/material.dart';

import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../theme/fs_tokens.dart';

/// F1-T 마스터 넘기기 시트의 멤버 한 줄.
class TransferMemberData {
  const TransferMemberData({required this.name, required this.infoText});

  final String name;

  /// '운영진 · 이번 달 15라운드'
  final String infoText;
}

/// F1-T 마스터 넘기기 시트에 보이는 값.
class MasterTransferSheetData {
  const MasterTransferSheetData({
    required this.titleText,
    required this.memberList,
  });

  /// '누구에게 마스터를 넘길까요?'
  final String titleText;

  /// 나를 뺀 모든 멤버 — 시트 안에서 스크롤
  final List<TransferMemberData> memberList;
}

/// F1-T 마스터 넘기기 시트 — 시안 19:946. 고르면 E3-M 확인창으로 간다.
class MasterTransferSheet extends StatelessWidget {
  const MasterTransferSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onMemberTap,
  });

  final MasterTransferSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onMemberTap;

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
            for (var i = 0; i < data.memberList.length; i++)
              GestureDetector(
                onTap: onMemberTap == null ? null : () => onMemberTap!(i),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: FsSpacing.paddingContentsXs,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.memberList[i].name,
                        style: FsTypography.boldH6.copyWith(
                          color: FsColors.contentsPrimary,
                        ),
                      ),
                      const SizedBox(height: FsSpacing.gapContentsXs),
                      Text(
                        data.memberList[i].infoText,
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
      ),
    );
  }
}
