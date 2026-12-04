import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../theme/fs_tokens.dart';
import '../../member/contents/member_parts.dart';

/// 설정 행 하나에 보이는 값.
class SettingRowData {
  const SettingRowData({
    this.iconAsset,
    this.placeholderText,
    required this.titleText,
    this.subText,
    this.isBold = false,
    this.hasArrow = true,
    this.isMuted = false,
  });

  /// 아이콘 22 (칸 28). 없으면 [placeholderText] 자리 원
  final String? iconAsset;

  /// 아이콘 대신 회색 원 안 글자 — '엠'(엠블럼)
  final String? placeholderText;
  final String titleText;

  /// '강남 버디클럽' · '누구나 바로 가입 · 정원 50명'
  final String? subText;

  /// 클럽 해산 — 굵게
  final bool isBold;

  /// 오른쪽 '>'
  final bool hasArrow;

  /// 클럽 탈퇴(마스터) — 회색 글자 · 누를 수 없음
  final bool isMuted;
}

/// 설정 행 — 시안 19:8. 위아래 10 · 사이 12 · 아이콘 28 · 제목 · 보조 · '>'.
class SettingRow extends StatelessWidget {
  const SettingRow({super.key, required this.data, this.onTap});

  final SettingRowData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final titleColor = data.isMuted
        ? FsColors.contentsSecondary
        : FsColors.contentsPrimary;
    final iconAsset = data.iconAsset;
    return GestureDetector(
      onTap: data.isMuted ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContentsSm,
        ),
        child: Row(
          children: [
            iconAsset != null
                ? SizedBox(
                    width: 28,
                    height: 28,
                    child: Center(
                      child: SvgPicture.asset(iconAsset, width: 22, height: 22),
                    ),
                  )
                : CirclePlaceholder(size: 28, text: data.placeholderText),
            const SizedBox(width: FsSpacing.gapContents2xl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.titleText,
                    style:
                        (data.isBold
                                ? FsTypography.boldH6
                                : FsTypography.regularH8)
                            .copyWith(color: titleColor),
                  ),
                  if (data.subText != null) ...[
                    const SizedBox(height: FsSpacing.gapContentsXs),
                    Text(
                      data.subText!,
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (data.hasArrow && !data.isMuted) ...[
              const SizedBox(width: FsSpacing.gapContents2xl),
              Text(
                '>',
                style: FsTypography.regularH8.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 항목 제목 — 굵은 14 + 회색 보조 12 (시안 '심볼 40종 · 또는 클럽명 1~2글자').
class SettingLabel extends StatelessWidget {
  const SettingLabel({super.key, required this.titleText, this.subText});

  final String titleText;
  final String? subText;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: titleText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          if (subText != null)
            TextSpan(
              text: subText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
        ],
      ),
    );
  }
}
