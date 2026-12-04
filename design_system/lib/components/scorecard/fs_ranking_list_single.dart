import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../theme/fs_tokens.dart';

/// Figma: rankingListSingle (3420:5994) — 2027 Friends Screen Library
///
/// 랭킹보드 한 줄 (높이 32 = 위아래 padding/contents/3xs 4 + 글자 24). 폭은 부모를 따른다.
/// [순위 28] [닉네임 · 행운 아이콘] ……… [완주 · 참가] [타수]
///
///   디자인 변수 : ranking · nickname · hasLuckIcon · hasResult ·
///                valueComplete · valueJoin · hasStroke · valueStroke
///   개발 추가   : isMe
///
/// 글자: 순위 reg/h5(행간 100%) · 닉네임 bold/h4 (최대 폭 150, 말줄임) ·
///       기록 reg/h8, 모두 contents/primary. 완주 ↔ 참가 사이 separatorDot 2 (contents/tertiary).
/// 간격: Player ↔ Record gap/contents/lg(8), 안쪽 gap/contents/sm(4).
class FsRankingListSingle extends StatelessWidget {
  const FsRankingListSingle({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.ranking = '999',
    this.nickname = '삼나무',
    this.hasLuckIcon = true,
    this.hasResult = true,
    this.valueComplete = '완주 3회',
    this.valueJoin = '참가 4회',
    this.hasStroke = true,
    this.valueStroke = '85타',
    // ── 개발 추가 ──
    this.isMe = false,
  });

  final String ranking;
  final String nickname;

  /// 디자인 콘솔 `hasLuckIcon` — 닉네임 옆 row/rowEventLucky 16
  final bool hasLuckIcon;

  /// 디자인 콘솔 `hasResult` — 완주 · 참가 횟수
  final bool hasResult;
  final String valueComplete;
  final String valueJoin;

  /// 디자인 콘솔 `hasStroke` — 타수
  final bool hasStroke;
  final String valueStroke;

  /// 개발 추가 — 내 줄. 시안 랭킹보드 "me" 줄(I1140:962;…;1140:5731)은
  /// 인스턴스에서 글자색을 #22BB5F 로 덮어쓴다 (변수 연결 없음).
  final bool isMe;

  /// 순위 칸 폭 — 토큰 대기: 시안 순위 글자 폭 28 (Size 토큰 없음)
  static const _rankWidth = 28.0;

  /// 닉네임 최대 폭 — 토큰 대기: 시안 max-w 150 (Size 토큰 없음)
  static const _nicknameMaxWidth = 150.0;

  /// 아이콘 크기 — 토큰 대기: 시안 row/rowEventLucky 16 (Size 토큰 없음)
  static const _iconSize = 16.0;

  /// 점 크기 — 토큰 대기: 시안 separatorDot 2 (Size 토큰 없음)
  static const _dotSize = 2.0;

  /// 토큰 대기: 시안 "me" 줄 #22BB5F (raw 값, contents/brand 로 연결 필요)
  ///   → FsColors.actionPrimary (#22BB5F) 임시
  static const _brand = FsColors.actionPrimary;

  @override
  Widget build(BuildContext context) {
    final color = isMe ? _brand : FsColors.contentsPrimary;
    final recordStyle = FsTypography.regularH8.copyWith(color: color);

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: FsSpacing.paddingContents3xs,
      ),
      child: Row(
        children: [
          // Player
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: _rankWidth,
                  child: Text(
                    ranking,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: FsTypography.regularH5L16.copyWith(color: color),
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContentsSm),
                // Name
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: _nicknameMaxWidth,
                          ),
                          child: Text(
                            nickname,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FsTypography.boldH4.copyWith(color: color),
                          ),
                        ),
                      ),
                      if (hasLuckIcon) ...[
                        const SizedBox(width: FsSpacing.gapContentsSm),
                        SvgPicture.asset(
                          FsAssets.rowEventLucky,
                          width: _iconSize,
                          height: _iconSize,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          // Record
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasResult) ...[
                Text(valueComplete, style: recordStyle),
                const SizedBox(width: FsSpacing.gapContentsSm),
                Container(
                  width: _dotSize,
                  height: _dotSize,
                  decoration: const BoxDecoration(
                    color: FsColors.contentsTertiary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContentsSm),
                Text(valueJoin, style: recordStyle),
              ],
              if (hasResult && hasStroke)
                const SizedBox(width: FsSpacing.gapContentsSm),
              if (hasStroke) Text(valueStroke, style: recordStyle),
            ],
          ),
        ],
      ),
    );
  }
}
