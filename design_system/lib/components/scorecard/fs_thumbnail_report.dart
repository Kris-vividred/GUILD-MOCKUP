import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../theme/fs_tokens.dart';

/// Figma: thumbnailReport (2203:13964) — 2027 Friends Screen Library / Video
///
/// 리포트 스윙 영상 썸네일 (126 × 126, radius/lg).
/// 바탕 img/Thumbnail (3146:4552 · 원본 2221:7822) 위에 어둡게 덮고 글자 두 줄.
///
///   디자인 변수 : (없음 — 라이브러리에 노출된 속성 없음)
///   개발 추가   : image · title · data · onTap
///
/// image 가 없으면 img/Thumbnail 자리표시(surface/secondary + ios_1024 72)를 그린다.
/// 글자: 위 medium/h7 · 아래 bold/h6, contents/white, padding/card/sm(14), 위아래 끝 정렬.
class FsThumbnailReport extends StatelessWidget {
  const FsThumbnailReport({
    super.key,
    // ── 개발 추가 ──
    this.image,
    this.title = '어프로치',
    this.data = '20.1m',
    this.onTap,
  });

  /// 개발 추가 — 썸네일 이미지 (null 이면 자리표시)
  final ImageProvider? image;

  /// 개발 추가 — 위 글자 (샷 종류, 2203:13976)
  final String title;

  /// 개발 추가 — 아래 글자 (거리, 2203:13977)
  final String data;

  /// 개발 추가 — 썸네일 누름 (영상 열기)
  final VoidCallback? onTap;

  /// 썸네일 크기 — 라이브러리 스펙 크기 126 × 126 (숫자 허용)
  static const size = 126.0;

  /// 자리표시 아이콘 — 토큰 대기: 시안 ios_1024 72 (Size 토큰 없음)
  static const _placeholderSize = 72.0;

  /// 토큰 대기: 시안 transparent/thumbnail-dim #10121433 (코드에 없음)
  ///   → FsColors.contentsPrimary (#101214) + 투명도 0.2 임시
  static const _dimOpacity = 0.2;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(FsRadius.lg);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: ClipRRect(
        borderRadius: radius,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (image != null)
                Image(image: image!, fit: BoxFit.cover)
              else
                ColoredBox(
                  color: FsColors.surfaceSecondary,
                  child: Center(
                    child: SvgPicture.asset(
                      FsAssets.imgThumbnail,
                      width: _placeholderSize,
                      height: _placeholderSize,
                    ),
                  ),
                ),
              Container(
                // 토큰 대기: padding/card/sm 14 → FsSpacing.paddingContentsLg (14) 임시
                padding: const EdgeInsets.all(FsSpacing.paddingContentsLg),
                color: FsColors.contentsPrimary.withValues(alpha: _dimOpacity),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 남은 차이: 시안 text-shadow 0 3.19 3.19 #0000004D 는 그림자 토큰이 없어 뺐다
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FsTypography.mediumH7L14.copyWith(
                        color: FsColors.contentsWhite,
                      ),
                    ),
                    Text(
                      data,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FsTypography.boldH6.copyWith(
                        color: FsColors.contentsWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
