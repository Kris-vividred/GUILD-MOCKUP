import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';

/// Figma: Report/clubDataCard (2251:4037) — 2027 Friends Screen Library
///
/// 클럽 측정 "나의 샷 데이터" 칸 (108 × 108). 부모가 넓히면(Expanded) 폭을 따른다.
///
///   디자인 변수 : underline(default_|disabled) · title · data
///   개발 추가   : pendingText
///
/// default_ — 제목 reg/h8 contents/secondary · 값 bold/h4 contents/brand
/// disabled — 제목 reg/h8 contents/tertiary · "데이터 준비중" medium/h7 contents/secondary
/// 제목 ↔ 값 gap/contents/card(10), 위아래 padding/card/xl(20), 가운데 정렬.
/// (`underline` 은 라이브러리 속성 이름 그대로 — 뜻은 데이터 있음/준비중)
enum FsClubDataCardUnderline { default_, disabled }

class FsClubDataCard extends StatelessWidget {
  const FsClubDataCard({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.underline = FsClubDataCardUnderline.default_,
    this.title = '캐리',
    this.data = '71.2m',
    // ── 개발 추가 ──
    this.pendingText = '데이터 준비중',
  });

  final FsClubDataCardUnderline underline;
  final String title;

  /// 디자인 콘솔 `data` — default_ 일 때 값
  final String data;

  /// 개발 추가 — disabled 일 때 문구 (라이브러리 고정 글자 '데이터 준비중')
  final String pendingText;

  /// 칸 크기 — 라이브러리 스펙 크기 108 × 108 (숫자 허용)
  static const size = 108.0;

  /// 토큰 대기: 시안 제목 · 값 글자 칸 높이 16 · 18 (Size 토큰 없음, 글자는 칸 가운데)
  static const _titleBox = 16.0;
  static const _dataBox = 18.0;

  /// 토큰 대기: 시안 contents/brand #22BB5F → FsColors.actionPrimary (#22BB5F) 임시
  static const _brand = FsColors.actionPrimary;

  bool get _disabled => underline == FsClubDataCardUnderline.disabled;

  @override
  Widget build(BuildContext context) {
    final titleStyle = FsTypography.regularH8.copyWith(
      color: _disabled ? FsColors.contentsTertiary : FsColors.contentsSecondary,
    );
    final dataStyle = _disabled
        ? FsTypography.mediumH7L14.copyWith(color: FsColors.contentsSecondary)
        : FsTypography.boldH4.copyWith(color: _brand);

    return SizedBox(
      width: size,
      height: size,
      child: Padding(
        // 토큰 대기: padding/card/xl 20 → FsSpacing.paddingContents2xl (20) 임시
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContents2xl,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _box(_titleBox, Text(title, style: titleStyle)),
            // 토큰 대기: gap/contents/card 10 → FsSpacing.gapContentsXl (10) 임시
            const SizedBox(height: FsSpacing.gapContentsXl),
            _box(
              _dataBox,
              Text(_disabled ? pendingText : data, style: dataStyle),
            ),
          ],
        ),
      ),
    );
  }

  /// 시안처럼 글자 칸 높이를 고정하고 글자는 칸 가운데에 둔다 (행간이 칸보다 커도 넘쳐 그림).
  Widget _box(double height, Widget text) => SizedBox(
    height: height,
    child: OverflowBox(
      maxHeight: double.infinity,
      child: Center(
        child: DefaultTextStyle.merge(
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          child: text,
        ),
      ),
    ),
  );
}
