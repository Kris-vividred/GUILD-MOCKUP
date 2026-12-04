import 'package:flutter/material.dart';

import '../../../components/chips/fs_chips.dart';
import '../../../theme/fs_tokens.dart';
import '../../competition/contents/competition_parts.dart';

/// 동그란 자리 표시 — 프로필 사진 · 아이콘 자리 (시안 '자리 표시').
///
/// 안쪽 글자는 자리 이름(닉네임 첫 글자 · '방패' 등). 시안 8 글자는
/// 토큰이 없어 엠블럼 자리와 같은 10 글자로 쓴다 (토큰 대기).
class CirclePlaceholder extends StatelessWidget {
  const CirclePlaceholder({super.key, this.size = 40, this.text});

  final double size;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: FsColors.contentsMuted,
        shape: BoxShape.circle,
      ),
      child: text == null
          ? null
          : Text(
              text!,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: FsTypography.regularC3L13.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
    );
  }
}

/// 멤버 목록 한 줄에 보이는 값.
class MemberRowData {
  const MemberRowData({
    required this.initialText,
    required this.name,
    this.hasAward = true,
    required this.subText,
    this.finishText,
    this.finishBadgeText,
  });

  /// 프로필 자리 글자 — 닉네임 첫 글자
  final String initialText;

  /// '김마스터 (나)'
  final String name;
  final bool hasAward;

  /// '이번 달 7라운드'
  final String subText;

  /// '대회 완주 52회' — 완주 기록이 없으면 null
  final String? finishText;

  /// 완주 배지 — '50회' · '10회'. 10회 단위를 넘긴 멤버만
  final String? finishBadgeText;
}

/// 멤버 행 — 시안 18:1435. 프로필 40 · 이름 · 이번 달 라운드 · 대회 완주.
/// 운영진 이상에게는 오른쪽 '…'(멤버 관리 E3)이 붙는다.
class MemberRow extends StatelessWidget {
  const MemberRow({
    super.key,
    required this.data,
    this.hasMore = false,
    this.onTap,
    this.onMoreTap,
  });

  final MemberRowData data;
  final bool hasMore;
  final VoidCallback? onTap;
  final VoidCallback? onMoreTap;

  @override
  Widget build(BuildContext context) {
    final finishText = data.finishText;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            CirclePlaceholder(text: data.initialText),
            const SizedBox(width: FsSpacing.gapContents2xl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AwardName(
                    name: data.name,
                    hasAward: data.hasAward,
                    style: FsTypography.boldH6.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.subText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                  if (finishText != null) ...[
                    const SizedBox(height: FsSpacing.gapContentsXs),
                    Row(
                      children: [
                        Text(
                          finishText,
                          style: FsTypography.boldC0L12.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                        if (data.finishBadgeText != null) ...[
                          const SizedBox(width: FsSpacing.gapContentsMd),
                          FsBadge(
                            color: FsBadgeColor.grey300,
                            text: data.finishBadgeText!,
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            if (hasMore) ...[
              const SizedBox(width: FsSpacing.gapContents2xl),
              GestureDetector(
                onTap: onMoreTap,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: FsSpacing.paddingContentsXs,
                  ),
                  child: Text(
                    '…',
                    style: FsTypography.boldH6.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
