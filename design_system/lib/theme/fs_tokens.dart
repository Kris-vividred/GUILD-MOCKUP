import 'package:flutter/material.dart';

/// FS 라이브러리 토큰 — 이름은 디자인 가이드(2027 Friends Screen Library) 변수 이름을 그대로 옮겼다.
///   `contents/primary` → FsColors.contentsPrimary · `gap/contents/md` → FsSpacing.gapContentsMd
///   `radius/xl` → FsRadius.xl · `bold/h4` → FsTypography.boldH4
/// Dart 예약어와 겹치는 이름은 끝에 `_` (stroke/default → FsStroke.default_).
/// 가이드에 없는 시안 원래 값은 FsRawColors 에 따로 모았다.
class FsColors {
  FsColors._();

  // ── background/* — 화면 바탕 ──
  static const backgroundPrimary = Color(0xFFFFFFFF);
  static const backgroundSecondary = Color(0xFFF6F8F9);

  // ── surface/* — 시트 · 팝업 · 카드 · 바 같은 컴포넌트 바탕 ──
  static const surfacePrimary = Color(0xFFFFFFFF);
  static const surfaceSecondary = Color(0xFFF6F8F9);

  // ── contents/* — 글자 · 아이콘 ──
  static const contentsPrimary = Color(0xFF101214);
  static const contentsSecondary = Color(0xFF6C7883);
  static const contentsTertiary = Color(0xFFADB9C2);
  static const contentsWhite = Color(0xFFFFFFFF);
  static const contentsError = Color(0xFFFA5E4C);
  static const contentsMuted = Color(0xFFECEFF1); // 자리 표시 · 비활성 면

  // ── border/* — 선 · 테두리 ──
  static const borderPrimary = Color(0xFFECEFF1);
  static const borderSecondary = Color(0xFFD0D7DC);
  static const borderTertiary = Color(0xFFADB9C2);
  static const borderMuted = Color(0xFFF6F8F9); // space 띠

  // ── action/* — 누르는 것의 바탕 ──
  static const actionPrimary = Color(0xFF22BB5F);
  static const actionPrimaryPress = Color(0xFF7AD69F);
  static const actionPrimaryDisabled = Color(0xFFD3F1DF);
  static const actionSecondary = Color(0xFFF6F8F9);
  static const actionTertiary = Color(0xFFFFFFFF);
  static const actionSortDefault = Color(0xFFFFFFFF);
  static const actionSortSelected = Color(0xFF101214);

  // ── badge/* ──
  static const badgePrimary = Color(0xFF101214);
  static const badgeQ = Color(0xFF3E454B);
  static const badgeSecondary = Color(0xFF6C7883);
  static const badgeTertiary = Color(0xFFADB9C2);
  static const badgeMuted = Color(0xFFF6F8F9);
  static const badgeBrand = Color(0xFF22BB5F);
  static const badgeT1 = Color(0xFFFA5E4C);
  static const badgeKakaoY = Color(0xFFFFDE11);
  static const badgeKakaoB = Color(0xFF523E33);
  static const badgeG = Color(0xFF11A500);
  static const badgeR = Color(0xFF2F67D4);

  // ── score/* (스코어카드 셀 · 매치) ──
  static const scoreEagle = Color(0xFFFF9D88);
  static const scoreBirdie = Color(0xFFFFD9D0);
  static const scoreBogey = Color(0xFFADB9C2);
  static const scoreDoubleBogey = Color(0xFFD0D7DC);
  static const scoreAllSquare = Color(0xFF101214);
  static const scoreUp = Color(0xFFFA5E4C);
  static const scoreDown = Color(0xFF8CD6FF);
}

/// 가이드 토큰이 없는 시안 원래 값 — 토큰처럼 보이는 이름을 붙이지 않고 따로 둔다
class FsRawColors {
  FsRawColors._();

  static const kakaoYellow = Color(0xFFFFDC00); // 카카오 버튼
  static const grey700 = Color(0xFF3E454B); // 매치 ALL SQUARED 원
  static const grey800 = Color(0xFF272C30); // 다크 바탕 · 퍼트 글자
  static const toastBackground = Color(0xCC555F67); // 토스트 #555F67 80%
  static const grey400 = Color(0xFF87929C); // 지역 1위 타일 테두리 (토큰 대기)
  static const green50 = Color(0xFFF4FCF7); // 내 지역 카드 바탕 (토큰 대기)
}

/// radius/*
class FsRadius {
  FsRadius._();

  static const none = 0.0;
  static const sm = 4.0;
  static const md = 8.0; // 버튼
  static const lg = 12.0;
  static const xl = 16.0; // 시트 상단 · 팝업
  static const full = 999.0; // 토글 필
}

/// gap/* · padding/* — 가이드 Spacing 이름 그대로 (gap = 요소 사이, padding = 안쪽 여백)
class FsSpacing {
  FsSpacing._();

  // ── gap/container/* ──
  static const gapContainerSm = 20.0;
  static const gapContainerMd = 30.0;
  static const gapContainerTitle = 20.0;

  // ── gap/contents/* ──
  static const gapContentsXs = 2.0;
  static const gapContentsSm = 4.0;
  static const gapContentsMd = 6.0;
  static const gapContentsLg = 8.0;
  static const gapContentsXl = 10.0;
  static const gapContents2xl = 12.0;
  static const gapContents3xl = 16.0;

  // ── padding/* ──
  static const paddingGlobal = 18.0;
  static const paddingScreenBottom = 40.0;
  static const paddingContainerSm = 20.0;
  static const paddingContainerMd = 30.0;
  static const paddingContainerLastBottom = 40.0;
  static const paddingPopupTop = 24.0;
  static const paddingPopupBottom = 18.0;
  static const paddingPopupContents = 6.0;

  // ── padding/contents/* ──
  static const paddingContents4xs = 2.0;
  static const paddingContents3xs = 4.0;
  static const paddingContents2xs = 6.0;
  static const paddingContentsXs = 8.0;
  static const paddingContentsSm = 10.0;
  static const paddingContentsMd = 12.0;
  static const paddingContentsLg = 14.0;
  static const paddingContentsXl = 16.0;
  static const paddingContents2xl = 20.0;
  static const paddingContents3xl = 24.0;
}

/// stroke/*
class FsStroke {
  FsStroke._();

  static const thin = 0.5; // dividerThin · iconRound 테두리
  static const default_ = 1.0; // 테두리
  static const divider = 1.0; // 구분선
  static const thick = 2.0;
  static const space = 12.0; // space 띠 (divider space)
}

/// Effect 스타일 — 라이브러리 shadow/*
class FsShadow {
  FsShadow._();

  /// shadow/floating — 떠 있는 내비 · 버튼 (0, 2) blur 15, #000000 15%
  static const floating = [
    BoxShadow(color: Color(0x26000000), offset: Offset(0, 2), blurRadius: 15),
  ];
}

/// Foundation motion — Motion & Easings 페이지 값 (콘솔 theme/fsMotion.ts 와 동일)
class FsMotion {
  FsMotion._();

  /// motion-spring — 탭 인디케이터 · 토글(Contents) 고른 칸
  static const springMass = 1.0;
  static const springStiffness = 400.0;
  static const springDamping = 24.0;

  /// motion-switch(4057:5549) — 끝에 닿음(+2) 150ms → 되돌아옴(-2) 100ms → 제자리 50ms, ease-in-out
  static const switchOverMs = 150;
  static const switchBackMs = 100;
  static const switchRestMs = 50;
  static const switchOvershoot = 2.0;

  /// 색 · 그림자처럼 스프링이 아닌 것 — 200ms ease-out
  static const colorMs = 200;

  /// motion-smooth — 스코어카드 접기/펼치기 350ms
  static const smoothMs = 350;
  static const smoothCurve = Cubic(0.16, 1, 0.3, 1);
}

/// 글자 토큰 — Spoqa Han Sans Neo. 이름은 가이드 그대로(bold/h4 → boldH4, medium/h7 → mediumH7).
/// 가이드와 줄 높이가 다른 자리는 끝에 L+줄높이(px)를 붙였다 — mediumH7L20 = medium/h7 · 줄 높이 20
class FsTypography {
  /// FS 라이브러리 서체. 토큰마다 명시한다 — DefaultTextStyle/AnimatedDefaultTextStyle 로
  /// 스타일을 "교체"하는 자리에서는 ThemeData.fontFamily 가 전달되지 않아 Roboto 로 그려졌다.
  static const family = 'SpoqaHanSansNeo';

  FsTypography._();

  /// 가이드 bold/h1 — 클럽 상세 클럽 이름 (20, lh 30)
  static const boldH1 = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 30 / 20,
    letterSpacing: -0.3,
  );

  static const boldH2 = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 26 / 18,
    letterSpacing: -0.2,
  );

  static const boldH4 = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 24 / 16,
    letterSpacing: -0.3,
  );

  /// 가이드 bold/h6 — 좌측 텍스트 버튼(ButtonTextUnderline) 검수 결과 반영
  static const boldH6 = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 20 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h3 — 컨테이너 카운트 (18, lh 1)
  static const regularH3L18 = TextStyle(
    fontFamily: family,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.0,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h8 — 팝업 설명·컨테이너 서브텍스트 (14/20)
  static const regularH8 = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 medium/h7 (14/20 Medium) — 토글 라벨
  static const mediumH7L20 = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 medium/h7 lh18 — 컨테이너 서브텍스트
  static const mediumH7L18 = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 18 / 14,
    letterSpacing: -0.2,
  );

  /// 가이드 bold/c2 (10/13) — 배지·내비 라벨
  static const boldC2L13 = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 13 / 10,
    letterSpacing: 0,
  );

  /// 가이드 regular/c3 (10/13) — multiText 배지 조각
  static const regularC3L13 = TextStyle(
    fontFamily: family,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 13 / 10,
    letterSpacing: 0,
  );

  /// 가이드 medium/c1 (12/18) — xlg 배지
  static const mediumC1 = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 18 / 12,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h5 16(lh AUTO=20) — 탭 비선택
  static const regularH5 = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 20 / 16,
    letterSpacing: -0.3,
  );

  /// 가이드 bold/h12 (13 · Bold · 18) — 캡션 굵게
  static const boldH12 = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 18 / 13,
    letterSpacing: -0.2,
  );

  static const regularH11 = TextStyle(
    fontFamily: family,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 18 / 13,
    letterSpacing: -0.26,
  );

  /// 가이드 bold/c0 (12, 줄 높이 100%) — 스코어 합계
  static const boldC0L12 = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -0.2,
  );

  /// 가이드 medium/h7 줄 높이 100% — 표 본문 · 토글(Round) 글자
  static const mediumH7L14 = TextStyle(
    fontFamily: family,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.0,
    letterSpacing: -0.2,
  );

  /// 가이드 regular/h5 줄 높이 100% — 프로필 파 대비
  static const regularH5L16 = TextStyle(
    fontFamily: family,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.0,
    letterSpacing: -0.3,
  );
}
