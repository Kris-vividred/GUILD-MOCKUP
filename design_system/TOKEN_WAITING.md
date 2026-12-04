# 토큰 대기 목록

/token-request 로 넘길 목록입니다. 시안 값에 맞는 토큰이 없어서 코드에서 임시 값을 쓰거나, 시안에서 변수 연결이 빠진 항목입니다.
토큰이 생기면 코드의 `토큰 대기` 주석을 찾아 바꾸고, 이 표에서 줄을 지웁니다.

## 바텀시트 (lib/screens/bottom_sheet/)

| 화면 · 파일:줄 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 국가 선택 · contents/country_row.dart:30 | 국번 칸 폭 60 | 숫자 60 | Size — 국번 칸 폭 60 |
| 국가 선택 · contents/country_row.dart:34 | 국번 색 gray/400 #87929C | FsColors.contentsSecondary (#6C7883) | Color — contents 계열 #87929C |
| 국가 선택 · contents/country_row.dart:44 | 국가명 mid/h9 (16 · Medium · 22) | FsTypography.boldH4 (16 · Bold) | Typography — mid/h9 |
| 국가 선택 · contents/country_row.dart:52 | 국가명 ↔ 체크 간격 17 | FsSpacing.gapContents3xl (16) | Spacing — gap 17 또는 시안을 16 으로 정리 |
| 국가 선택 · country_select_view.dart:58 | 간격 26 | FsSpacing.gapContainerSm (20) | Spacing — gap 26 또는 시안 정리 |
| 등급 리스트 · grade_list_view.dart:34 | 행 높이 48 | 허브 FsCheckListContent 의 rowHeight 에 숫자 48 (허브 기본값은 46) | Size — 리스트 행 높이 48 |
| 캘린더 시트 · contents/calendar_legend.dart:26 | 범례 두 쌍 사이 간격 14 | FsSpacing.paddingContentsLg (14) | Spacing — gap 14 |
| 캘린더 시트 · contents/calendar_legend.dart:46 | 범례 점 8 | FsSpacing.paddingContentsXs (8) — 여백 토큰을 크기에 씀 | Size — 범례 점 8 |
| 캘린더 시트 · calendar_select_view.dart:115 | 달력 ↔ 범례 18 | FsSpacing.paddingGlobal (18) | Spacing — gap 18 |
| 캘린더 시트 · calendar_select_view.dart:96 | 콘텐츠 위아래 30 (변수 연결 없는 숫자) | FsSpacing.paddingContainerMd (30) | 시안에 변수 연결 (924:3015 전체가 변수 미연결 옛 시안) |

## 팝업 (lib/screens/popup/) — 코드에는 숫자를 넣지 않았고, 시안에서 변수 연결이 빠진 것

| 화면 · 파일:줄 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 팝업 6종 (1483:65226 · 1194:*) · 허브 FsPopup | Text Container gap 10 (변수 없음) | 허브 FsSpacing.gapContentsXl | 시안에 gap/contents/xl 연결 |
| PopupDefault 1483:65226 · message_popup_view.dart:8 | 빈 Contents 슬롯 높이 96 | 그리지 않음 (남은 차이) | Size — 팝업 Contents 기본 높이 96 |
| 이용권 스크롤 1194:59454 · ticket_list_popup_view.dart:9 | 스크롤바 6×60, x 282 | 그리지 않음 (남은 차이) | Size — 스크롤바 폭 · 길이 |
| PopupProgress 1483:65227 · 허브 FsPopupProgress | py 기본 토큰 s-40, 글자 크기 · 행간 · 자간 변수 없음 | 허브 FsSpacing.paddingScreenBottom · boldH2 · regularH8 | 시안에 의미 토큰 · 글자 스타일 연결 |
| 팝업 버튼 (1194:* 인스턴스, 1483:65226) | padding/900 · padding/100, `padding/contents/3sx` (3xs 오타) | 허브 paddingContents3xl · paddingContents3xs | 시안 변수 이름 정리 |
| Title + Info rows 1194:59353 · info_popup_view.dart:8 | 값 영역 gap 4 (숫자), 행간 normal | 허브 FsPopupInfoRow (regularH5 행간 20) | Spacing gap 4 연결, 행간 기준 확정 |

## 리포트 (lib/screens/report/)

| 화면 · 파일:줄 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 스코어카드 카드 · contents/screen_list_card.dart:54 | padding/card/md 16 · card/xs 12 | FsSpacing.paddingContentsXl (16) · paddingContentsMd (12) | Spacing — padding/card/md · card/xs |
| 클럽 측정 카드 · contents/training_list_card.dart:43 | padding/card/md 16 · card/sm 14 | FsSpacing.paddingContentsXl (16) · paddingContentsLg (14) | Spacing — padding/card/md · card/sm |
| 스코어카드 · 클럽 측정 카드 | 카드 min-h 88 | 뺌 (내용 높이) | Size — 카드 최소 높이 88 |
| 스코어카드 점수 · screen_list_card.dart:121 / 클럽 거리 · training_list_card.dart:80 | bold/s1 (24 · Bold · 행간 1.3) | FsTypography.boldH2 (18) — 크기 차이 큼 | Typography — bold/s1 |
| 스코어카드 인원 ↔ 홀 세로선 · screen_list_card.dart:88 | 높이 9, 선 색 변수 없음(이미지) | FsSpacing.gapContentsXl (10) · FsColors.borderTertiary | Size 9 또는 시안 정리, 선 색 변수 연결 |
| 기록분석 카드 · record_analysis_view.dart:35 | 행 간격이 기본 토큰 s-20 에 연결 | FsSpacing.gapContainerSm (20) | 시안에 의미 토큰 연결 |
| 라운드분석 표 · 허브 FsRoundTableRow | 행 위 여백이 기본 토큰 padding/100 에 연결 | 허브 그대로 (4) | 시안에 의미 토큰 연결 |

## 리포트 4차 (lib/screens/report/ — 클럽 측정 기록 · 트레이닝 · 클럽 측정 상세)

| 화면 · 파일                                                                                                                                                 | 시안 값                                                                                                                | 지금 쓴 것                                                                | 요청할 토큰                                                  |
| ------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------- | ------------------------------------------------------- |
| 빈 상태 흐림 · club_record_list_view.dart `_dimOpacity` · report_training_view.dart · report_training_recent_club.dart · club_measure_view.dart `dimOpacity` | opacity 50% (1690:43540 · 1693:47511)                                                                               | 숫자 0.5                                                                | Opacity — 빈 상태(가상 샘플) 투명도                               |
| 클럽 정보 거리 · contents/report_club_info.dart                                                                                                               | bold/h1 (20 · Bold · 30)                                                                                            | FsTypography.boldH2 (18 · 26)                                         | Typography — bold/h1                                    |
| 클럽 정보 거리 (빈 상태) · contents/report_club_info.dart                                                                                                        | contents/dimed #D0D7DC                                                                                              | FsColors.borderSecondary (#D0D7DC, 의미는 테두리)                           | Color — contents/dimed                                  |
| 클럽 정보 등급 · contents/report_icons.dart `lgSize`                                                                                                          | flGrade size lg 36                                                                                                  | Md SVG 를 36 으로 키움                                                     | Icons — flaGradeLevel…Lg (S · A · B · C) · D · E 아이콘 등록 |
| 빈 상태 안내 · contents/report_info_text.dart                                                                                                                | mid/h7 (14 · 행간 100%)                                                                                               | FsTypography.mediumH7L14 (허브 전용 스타일)                                  | Typography — mid/h7 행간 기준 확정                            |
| 누적 연습 라벨 · report_training_recent_club.dart `_Stat`                                                                                                     | mid/h7 (행간 normal, 칸 18)                                                                                            | FsTypography.mediumH7L18                                              | 〃                                                       |
| 누적 카드 세로선 · report_training_recent_club.dart `_dividerLength`                                                                                           | 길이 24                                                                                                               | FsSpacing.paddingContents3xl (24, 의미는 여백)                             | Size — 구분선 길이 24                                        |
| 월 묶음 카드 간격 · club_record_list_view.dart `_MonthGroup`                                                                                                   | gap/contents/card 10                                                                                                | FsSpacing.gapContentsXl (10)                                          | Spacing — gap/contents/card                             |
| 상세 9칸 ↔ 버튼 · club_record_detail_view.dart                                                                                                               | gap 10                                                                                                              | FsSpacing.gapContentsXl (10)                                          | 시안 변수 연결 확인                                             |
| 상세 clubInfo 좌우 · club_record_detail_view.dart                                                                                                           | px 24 (변수 연결 없는 숫자)                                                                                                 | FsSpacing.paddingContents3xl (24)                                     | 시안에 spacing 변수 연결                                       |
| 광고 배너 · report_training_view.dart `_adHeight`                                                                                                           | 339 × 90, 그라데이션 #FF6B00→#FF9900 · 글자 16.741px                                                                       | 이미지 한 장 (결정 7) · 높이 숫자 90                                             | 배너 이미지 규격 확정 (변수 대상 아님)                                 |
| 샷 분포도 · contents/report_shot_dispersion.dart                                                                                                            | 가이드 251.136 × 250 · 점 r 2.27 · 점선 3.43/4.58 · 대각선 · 타원 30% · 글자 묶음 left/right 24 · top 36 · 글자 칸 12 · 18            | 숫자 (차트 스펙)                                                            | Chart — 분포도 스펙 · 투명도 토큰                                 |
| 목표 적중률 · contents/report_target_rate.dart                                                                                                               | 캡슐 280 × 240 (띠 50 · 막대 80) · 원 230 (r 115 · 75 · 35) · 글자 위치 · #22BB5F 30% · Grey(backup)/100 · /300 · 글자 18 변수 없음 | 숫자 (차트 스펙) · borderPrimary · contentsTertiary · boldH2 / regularH3L18 | 시안에 의미 색 · 글자 스타일 연결, Chart 스펙                          |

## 리포트 4차 묶음 B (lib/screens/report/ — 클럽별 통계 · 샷 데이터 내기록 · 평균기록 비교)

09_tokens 에는 있지만 fs_tokens.dart 에 아직 생성되지 않은 토큰이 많다 (contents/brand · contents/brand-disabled · light/s3 · gap/contents/card · padding/card/*). fs_tokens.dart 는 고치지 않고 같은 값 · 가까운 토큰을 임시로 쓴다.

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 그래프 최고 글자 · 범례 · '평균보다 +' · contents/club_stats_chart.dart `_label` · club_stats_view.dart `_LegendItem` · contents/shot_compare_row.dart | contents/brand #22BB5F | FsColors.actionPrimary | Color — contents/brand 생성 |
| 음수 범례 · '평균보다 −' · club_stats_view.dart `_LegendItem` · contents/shot_compare_row.dart | functional/S1 #FF9D88 | FsColors.scoreEagle (의미 다름) | Color — 그래프 음수 · 평균 이하 의미 토큰 |
| 음수 막대 · contents/club_stats_chart.dart `_ChartPainter` | functional/S2 #FFD9D0 | FsColors.scoreBirdie (의미 다름) | Color — 그래프 음수 막대 의미 토큰 |
| 양수 막대 · contents/club_stats_chart.dart `_positiveBarAlpha` | primary green/300 #A7E4BF (Primitive 직접 연결) | actionPrimary + 투명도 숫자 0.4 (흰 바탕 위 같은 색) | Color — contents/brand-disabled 생성 또는 그래프 막대 의미 토큰, 시안에 의미 토큰 연결 |
| 그래프 날짜 · contents/club_stats_chart.dart `_dateOpacity` | opacity 80% | 숫자 0.8 | Opacity — 그래프 축 글자 |
| 빈 상태 흐림 · club_stats_view.dart `_dimOpacity` | opacity 50% | 숫자 0.5 | (위 묶음 A 와 같은 항목) |
| 타일 값↔단위 · contents/statistics_card.dart · 비교 값↔단위 · contents/shot_compare_row.dart | gap/contents/valueText 1 | FsStroke.default_ (1, 의미는 선) | Spacing — gap/contents/valueText 생성 |
| 타일 격자 간격 · club_stats_view.dart `_tiles` | gap 10 (gap/contents/card) | FsSpacing.gapContentsXl (10) | Spacing — gap/contents/card 생성 |
| 칩 사이 · club_stats_view.dart `_chipArea` | gap/contents/sort 10 | FsSpacing.gapContentsXl (10) | Spacing — gap/contents/sort 생성 |
| 타일 안쪽 · contents/statistics_card.dart | padding/card/xs 12 | FsSpacing.paddingContentsMd (12) | Spacing — padding/card/xs 생성 |
| 비교 카드 위아래 · shot_compare_view.dart | padding/card/2xs 10 | FsSpacing.paddingContentsSm (10) | Spacing — padding/card/2xs 생성 |
| VS 프로필 간격 · shot_compare_profile.dart | s-16 (Primitive 직접 연결) | FsSpacing.gapContents3xl (16) | 시안에 의미 토큰 연결 |
| VS 글자 · shot_compare_profile.dart | light/s3 (36 · Light) | FsTypography.regularH3L18 (18 · Regular) — 크기 차이 큼 (남은 차이) | Typography — light/s3 생성 |
| 비교 값 · contents/shot_compare_row.dart | bold/h1 (20 · Bold · 30) | FsTypography.boldH2 (18 · 26) | Typography — bold/h1 (묶음 A 와 같은 항목) |
| 범례 제목 · club_stats_view.dart `_legend` | mid/h7 (행간 normal) | FsTypography.mediumH7L18 | Typography — mid/h7 행간 기준 확정 |
| 표 구질 머리 · 표 값 · 단위 · shot_data_table.dart | mid/h7 · reg/h5 · reg/c3 (행간 100%) | mediumH7L14 · regularH5L16 · regularC3L13 (허브 전용 스타일) | Typography — 행간 100% 스타일 확정 |
| 타일 높이 · contents/statistics_card.dart `_minHeight` | min-h 78 | 숫자 78 | Size — 통계 타일 최소 높이 |
| 표 행 · 왼쪽 열 · shot_data_table.dart `_rowHeight` · `_categoryWidth` | 56 · 129 | 숫자 | Size — 표 행 높이 · 고정 열 폭 |
| 이름 ▾ · shot_compare_profile.dart `_dropdown` | 아이콘 12 | 숫자 12 | Size — 아이콘 12 |
| 그래프 · contents/club_stats_chart.dart | 높이 320 · 막대 24 (60~124) · 칸 54 · 점 r 3 · 선 1.4 / 2 · 점선 2/3 · 범례 막대 14 × 4 | 숫자 (차트 스펙) | Chart — 콤보 그래프 스펙 |

프로필 72 · 프로필 칸 105 · VS 칸 41 은 시안 스펙 크기라 숫자로 둔다 (목록 아님).

## 리포트 4차 묶음 C (lib/screens/report/ — 스코어카드 상세 · 공유하기)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 공유 카드 큰 점수 · scorecard_share_card.dart | bold/s2 (42 · Bold · 행간 1.3) | FsTypography.boldH2 (18) — 크기 차이 큼 (남은 차이) | Typography — bold/s2 생성 |
| 공유 카드 BI 바 · scorecard_share_card.dart | gray/700 #3E454B (Primitive 직접 연결) | FsColors.badgeQ (같은 값, 의미 다름) | Color — 어두운 바탕 의미 토큰, 시안 연결 |
| 공유 카드 BI 바 높이 · scorecard_share_card.dart | py 6 + 높이 48 고정 | 위아래 FsSpacing.paddingContentsXl (16) | Size — 바 높이 48 또는 시안 Hug 정리 |
| 공유 카드 그림자 · scorecard_share_card.dart | 0 0 20 10 #162B4F 2% (raw) | 그리지 않음 (남은 차이) | Elevation — 카드 그림자 |
| 상세 Top 간격 · scorecard_detail_header.dart | s-18 (Primitive 직접 연결) | FsSpacing.paddingGlobal (18) | 시안에 의미 토큰 연결 |
| 상세 메타 세로선 · scorecard_detail_header.dart | 높이 9 · 선 0.5 #ADB9C2 (이미지) | gapContentsXl (10) · FsStroke.thin · borderTertiary | Size 9, 선 색 변수 연결 (묶음 리포트와 같은 항목) |
| 상세 매장 줄 · scorecard_detail_header.dart | 높이 48 고정 | 위아래 paddingContentsLg (14) | Size 48 또는 시안 Hug 정리 |
| 카드 사이 · 범례 위 · scorecard_detail_view.dart `_cards` | gap 24 (Main Frame) | FsSpacing.paddingContents3xl (24) | Spacing — gap 24 생성 또는 연결 확인 |
| 랭킹 상자 · scorecard_detail_ranking.dart `_boxHeight` | h · max-h 360 | 숫자 360 | Size — 랭킹 상자 높이 |
| 라운드분석 안내 문구 · scorecard_detail_view.dart | #ADB9C2 · 16 raw (변수 없음), 슬롯 높이 120 | contentsTertiary · regularH5 · 위아래 paddingScreenBottom (40) | 시안에 contents/tertiary · reg/h5 연결, Size 120 |
| 미니맵 · scorecard_detail_hole.dart `_miniMapHeight` | 높이 248 | 숫자 248 | Size — 미니맵 높이 |
| 홀 정보 줄 · scorecard_detail_hole.dart | padding s-12 (Primitive) · 결과 contents/brand | paddingContentsMd (12) · actionPrimary | 시안 의미 토큰 연결 · contents/brand 생성 (묶음 B 와 같은 항목) |

아이콘 16(titleBack · titleForward) · 프로필 원 36 은 스펙 크기라 숫자로 둔다.

## 리포트 4차 공유하기 편집형 (lib/screens/report/ — scorecard_share_edit_*)

카드는 360 기준으로 그린 뒤 칸 폭(339)에 맞게 줄인다 — 아래 값은 360 기준 (시안 값 ÷ 0.9417).

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 고른 칸 테두리 · 띠 바탕 · 합계 글자 · contents/share_background_item.dart · contents/share_layout_thumb.dart · scorecard_share_edit_card_b.dart | border/brand · contents/brand #22BB5F | FsColors.actionPrimary (같은 값) | Color — border/brand · contents/brand 생성 (묶음 B · C 와 같은 항목) |
| 카드 A 아래 상자 · scorecard_share_edit_card_a.dart `_boxAlpha` | transparent/reportcard01 #101214 40% | contentsPrimary + 투명도 0.4 | Color — transparent/reportcard01 생성 |
| 카드 dim · scorecard_share_edit_card.dart `ShareEditCardDim` | raw rgba — A #0D1322 0 → 14% → 50% (23.6% · 51.9% · 100%), B #0D1322 0 → 검정 90% (30.3% · 100%) | contentsPrimary + 투명도 (숫자 stop · alpha) | Color/Gradient — 카드 dim 그라데이션 토큰 + 시안 연결 |
| 카드 큰 점수 · scorecard_share_edit_card_a.dart · _b.dart | bold/s2 (42 · 행간 1.3) | FsTypography.boldH2 (18) — 크기 차이 큼 (남은 차이) | Typography — bold/s2 생성 (묶음 C 와 같은 항목) |
| 카드 B 띠 숫자 · scorecard_share_edit_card_b.dart `_holeText` | Medium 10 · 행간 normal (변수 없음) | FsTypography.regularC3L13 (Regular 10) | Typography — medium/c 10 생성 + 시안 연결 |
| 카드 B 띠 칸 · scorecard_share_edit_card_b.dart `_cellWidth` · `_cellGap` · `_totalSize` | 칸 폭 14 · 칸 사이 3 · 합계 동그라미 20 (변수 없음) | 숫자 14 · 3 · 20 | Size · Spacing — 띠 칸 · 동그라미 |
| 카드 A 상자 위치 · scorecard_share_edit_card_a.dart | 절대 좌표 left 9.42 · top 247.66 (339 기준, 변수 없음) | 좌우 paddingContentsSm (10) · 아래 paddingContentsLg (14) | 시안 오토 레이아웃 정리 + 여백 토큰 연결 |
| 카드 B 점수 · 이름 위치 · scorecard_share_edit_card_b.dart | 절대 좌표 left 22.6 · top 271.27 · 244.83 (변수 없음) | 좌우 paddingContents3xl (24) · 띠 위 gapContents2xl (12) | 시안 오토 레이아웃 정리 + 여백 토큰 연결 |
| 카드 로고 · scorecard_share_edit_card.dart `ShareEditCardHeader` | bi/logo 122 × 12 (360 기준) | 기존 biLogo.svg 132 × 16 (여백 포함, 글자 모양 같음) | Size — 로고 크기, 로고 에셋 한 벌로 정리 |
| 배경 칸 · contents/share_background_item.dart `_itemSize` | 칸 폭 · 원 60, 바탕 Grey/50 (원시 색) | 숫자 60 · surfaceSecondary (같은 값) | Size — 60, 시안 의미 색 연결 |
| 배경 아이콘 색 · assets/fs/share/*.svg | Key(backup) p1 · p2 · p3 · Grey(backup) b2 (원시 색) | SVG 원본 색 그대로 | 아이콘 색 의미 토큰 + 허브 아이콘 등록 (아래 허브 요청) |
| 레이아웃 썸네일 · contents/share_layout_thumb.dart `_thumbSize` | 90 | 숫자 90 | Size — 썸네일 90 |
| 썸네일 사이 · scorecard_share_edit_view.dart | gap/contents/card 10 | FsSpacing.gapContentsXl (10) | Spacing — gap/contents/card 생성 (clubDataCard 와 같은 항목) |
| 고른 썸네일 덮개 · contents/share_layout_thumb.dart | 흰색 60% + #ECEFF1 0.5 (변수 미연결, B 칸만) | 그리지 않음 (남은 차이 — 의도 확인 필요) | 디자인 확인 후 Color 토큰 연결 |
| 화면 프레임 폭 · 1738:10889 · 1738:11491 | 375 (기준 360) | 360 기준으로 그림 | 시안 프레임 360 으로 정리 |

## 허브 요청 (공유하기 편집형)

| 항목 | 내용 | 지금 |
|---|---|---|
| 아이콘 4종 | 캐릭터 (1738:11282, 아이콘 인스턴스가 아닌 프레임 `_1`) · 코스 (1738:11298 `main/30, course`) · 카메라 32 (1738:11395) · 앨범 (1738:11437) — 허브 Icons 에 없음 | 시안 SVG 를 assets/fs/share/share{Character · Course · Camera · Album}.svg 로 임시 이름 등록. 허브 이름이 정해지면 바꾼다 |
| 카드 레이아웃 C–F | 썸네일(1738:12569 · 12573 · 12577 · 12581)만 있고 카드 시안 없음 — 시안 대기 | 고르면 카드는 A 로 그림 (사용자 결정 1) |
| 코스 배경 사진 | 시안 없음 — 시안 대기 | courseImage null → 빈 바탕 (surfaceSecondary) |
| 선택 칸 컴포넌트화 | 배경 아이콘 칸 (원 60 + 라벨, 선택 테두리) · 레이아웃 썸네일 (90, 선택 테두리) — 다른 화면에서도 쓰면 라이브러리 컴포넌트로 | 화면 부분으로 둠 (contents/share_background_item.dart · share_layout_thumb.dart) |

## 리포트 4차 묶음 D (lib/screens/report/ — 리포트 스크린 탭 · 스코어카드 목록 · 기록 분석)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 핸디 숫자 · report_screen_handi.dart / 베스트 점수 · contents/best_score_card.dart | bold/s2 (42 · Bold · 행간 1.3) | FsTypography.boldH2 (18) — 크기 차이 큼 | Typography — bold/s2 |
| 베스트 '타' · contents/best_score_card.dart | light/s3 (36 · Light) | FsTypography.regularH3L18 | Typography — light/s3 |
| 평균 값 · contents/record_analysis_title.dart | bold/h1 (20 · 30) | FsTypography.boldH2 (18) | Typography — bold/h1 (4차 대기와 같음) |
| 목록 이름 · 단위 · contents/record_count_row.dart / 기록 단위 · report_screen_handi.dart | reg/h5 (16 · 행간 100%) | FsTypography.regularH5 (행간 20) | Typography — reg/h5 행간 기준 확정 |
| 평균 라벨 · 그림 위 라벨 · 베스트 날짜 | mid/h7 (행간 100%) | FsTypography.mediumH7L14 (허브 전용) | Typography — mid/h7 행간 기준 확정 |
| 레이더 알약 글자 · contents/report_radar_chart.dart | bold/c2 · reg/c3 (10 · 행간 100%) | boldC2L13 · regularC3L13 | Typography — c2 · c3 행간 기준 확정 |
| 값 ↔ 단위 · contents/record_count_row.dart | gap/contents/valueText 1 | FsStroke.default_ (1) | Spacing — gap/contents/valueText |
| 칩 간격 · 타일 · 카드 간격 (기록 분석 · 스코어카드 목록 · 스크린 탭) | gap/contents/sort 10 · gap/contents/card 10 | FsSpacing.gapContentsXl (10) | Spacing — gap/contents/sort · card |
| 베스트 카드 여백 · contents/best_score_card.dart | padding/card/xl 20 · card/lg 18 | paddingContents2xl (20) · paddingGlobal (18) | Spacing — padding/card/xl · lg |
| 최고 기록 카드 · report_screen_handi.dart | padding/card/lg 18 | FsSpacing.paddingGlobal (18) | Spacing — padding/card/lg |
| 그래프 제목 ↔ 그래프 · record_analysis_detail_view.dart | 기본 토큰 s-40 | FsSpacing.paddingContainerLastBottom (40) | 시안에 의미 토큰 연결 |
| 최고 기록 세로선 · report_screen_handi.dart | 길이 24 | FsSpacing.paddingContents3xl (24) | Size — 구분선 길이 24 (4차 대기와 같음) |
| 베스트 카드 테두리 · contents/best_score_card.dart | border/brand #22BB5F | FsColors.actionPrimary | Color — border/brand |
| 빈 상태 핸디 숫자 · report_screen_handi.dart | contents/dimed #D0D7DC | FsColors.borderSecondary | Color — contents/dimed (4차 대기와 같음) |
| 추이 면적 · contents/record_trend_chart.dart / 퍼트 3번째 조각 · contents/record_detail_section.dart | primary green/300 #A7E4BF | FsColors.actionPrimaryDisabled (#D3F1DF) | Color — 차트 초록 단계 |
| 스코어 분포 '보기' 조각 · contents/record_detail_section.dart | #B4F6FF (변수 없음) | FsColors.scoreDown (#8CD6FF) — 더블보기와 같은 색이 됨 | Color — 스코어 보기 색 |
| 레이더 알약 · contents/report_radar_chart.dart | #1FA856 (변수 없음) | FsColors.actionPrimary | Color — 또는 시안을 brand 로 정리 |
| 레이더 내 면적 · contents/report_radar_chart.dart | #22BB5F 30% | actionPrimary + 투명도 0.3 | Opacity — 차트 면적 투명도 |
| 빈 상태 흐림 · report_screen_view.dart · report_screen_handi.dart · scorecard_history_view.dart · scorecard_list_view.dart `dimOpacity` | opacity 50% | 숫자 0.5 | Opacity — 빈 상태 투명도 (4차 대기와 같음) |
| 차트 스펙 — contents/record_trend_chart.dart · record_half_donut.dart · record_launch_fan.dart · report_radar_chart.dart · record_course_map.dart | 그래프 180 · 점 9 · 선 2 · 점 간격 742/9 · 반원 339×140 (r 130 · 64.5) · 공 24×35 · 부채꼴 r 150 · 38° · 레이더 r 90 · 알약 20 · 범례 점 8 · 그림 339×204 · 339×180 · 글자 자리 | 숫자 (차트 스펙) | Chart — 스펙 확정 |
| 카드 크기 · contents/best_score_card.dart · contents/record_count_row.dart | 베스트 카드 184 × 188 이상 · 목록 폭 260 · 점 12 | 숫자 (컴포넌트 스펙) | Size — 시안 로컬 컴포넌트 스펙 |
| 핸디 캐릭터 · report_screen_handi.dart | img 110 × 100, 사진 157.4 · -2.43° | 숫자 (이미지 배치) | 이미지 규격 확정 (변수 대상 아님) |
| 핸디 숫자 줄 높이 · report_screen_handi.dart `_handiLineHeight` | bold/s2 42 × 행간 1.3 (54.6) | 숫자 (글자 boldH2 임시라 줄 높이만 스펙 고정) | Typography — bold/s2 생기면 SizedBox 제거 |
| 비교 행 글자 칸 · contents/shot_compare_row.dart `_nameBoxHeight` · `_diffBoxHeight` | 시안 글자 레이어 고정 높이 19 · 13 (줄 높이 20 · 18 보다 작음 → 행 76) | 숫자 (시안 레이어 크기) | 시안 정리 — 글자 칸을 hug 로 바꾸면 제거 |

## calendar (lib/components/calendar/ · lib/components/picker/) — 값이 같은 기존 토큰을 임시로 쓰고 `토큰 대기` 주석을 단 것

| 컴포넌트 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| FsCalendarNumber · fs_calendar_number.dart `_brand` | contents/brand #22BB5F (Selected 원 · Today 글자) | FsColors.actionPrimary (#22BB5F) | Color — contents/brand 를 fs_tokens.dart 에 생성 (09_tokens 에는 있음) |
| FsCalendarNumber · fs_calendar_number.dart `dot1Color` | functional/s1 #FF9D88 (매장 휴업일 점) | FsColors.scoreEagle — 의미가 다른 토큰 | Color — 휴무 점 의미 토큰 (예: calendar/rest-store) |
| FsCalendarNumber · fs_calendar_number.dart `dot2Color` | functional/s4 #8CD6FF (프로 휴무일 점) | FsColors.scoreDown — 의미가 다른 토큰 | Color — 휴무 점 의미 토큰 (예: calendar/rest-pro) |
| FsCalendarNumber · fs_calendar_number.dart `_dotSize` · `_restTop` | Rest 점 6 · top 35 | 숫자 6 · 35 | Size — 휴무 점 지름 · 위치 |
| FsPickerMonth · fs_picker_month.dart `_arrow` | 갈 수 없는 화살표 gray/100 #ECEFF1 (contents/muted) | FsColors.borderPrimary (#ECEFF1, 의미는 테두리) | Color — contents/muted 를 fs_tokens.dart 에 생성 |
| FsPickerMonth · fs_picker_month.dart `_arrowSize` | arrow/calendar 16 | 숫자 16 | Size — 아이콘 16 |
| FsCalendar · fs_calendar.dart (헤더 ↔ 요일) | Calendar/Booking pt 20 (변수 연결 없음) | FsSpacing.gapContainerSm (20) | 시안에 spacing 변수 연결 |
| (다음 작업) History · 범례 | contents/muted-alt #F6F8F9 · 범례 점 8 · 범례 gap 14 · History 겹침 -8 · venue 아이콘 12 | 아직 안 씀 | Color contents/muted-alt 생성 · Size · Spacing |

셀 42 × 42 (calendarNumber) · 42 × 78 (calendarDayBooking) 은 라이브러리 스펙 크기라 숫자로 둔다 (목록 아님).

## indicator (lib/components/indicator/)

| 컴포넌트 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| FsCarouselDot · fs_carousel_dot.dart `_brand` | ActiveGreen contents/brand #22BB5F | FsColors.actionPrimary | Color — contents/brand 생성 |
| FsCarouselDot · fs_carousel_dot.dart `_dimed` | DefaultNor · More contents/dimed #D0D7DC (라이브러리는 HEX 고정) | FsColors.borderSecondary (의미는 테두리) | Color — contents/dimed 생성 + 라이브러리 변수 연결 |
| FsCarouselDot · fs_carousel_dot.dart `_dimOpacity` | DefaultDim 흰색 30% | contentsWhite + 투명도 0.3 | Color/Opacity — 흰 점 30% |
| FsCarouselDot · fs_carousel_dot.dart `_moreSize` | DefaultMore 지름 4 | 숫자 4 | Size — 점 4 |

점 6 · 그룹 54(5칸)는 라이브러리 스펙 크기라 숫자로 둔다.

## thumbnailReport (lib/components/scorecard/fs_thumbnail_report.dart)

| 위치 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 덮개 `_dimOpacity` | transparent/thumbnail-dim #10121433 | FsColors.contentsPrimary + 투명도 0.2 | Color — transparent/thumbnail-dim 생성 |
| 글자 여백 | padding/card/sm 14 | FsSpacing.paddingContentsLg (14) | Spacing — padding/card/sm 생성 |
| 자리표시 `_placeholderSize` | ios_1024 72 | 숫자 72 | Size — 썸네일 자리표시 72 |
| 글자 그림자 | text-shadow 0 3.19 3.19 #0000004D | 뺌 (남은 차이) | Shadow — 글자 그림자 토큰 |

126 × 126 은 라이브러리 스펙 크기라 숫자로 둔다.

## clubDataCard (lib/components/scorecard/fs_club_data_card.dart)

| 위치 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| 값 색 `_brand` | contents/brand #22BB5F | FsColors.actionPrimary | Color — contents/brand 생성 |
| 제목 ↔ 값 | gap/contents/card 10 | FsSpacing.gapContentsXl (10) | Spacing — gap/contents/card 생성 |
| 위아래 여백 | padding/card/xl 20 | FsSpacing.paddingContents2xl (20) | Spacing — padding/card/xl 생성 |
| 글자 칸 `_titleBox` · `_dataBox` | 높이 16 · 18 | 숫자 16 · 18 | Size — 또는 시안에서 글자 칸 hug 로 정리 |

108 × 108 은 라이브러리 스펙 크기라 숫자로 둔다.

## rankingListSingle (lib/components/scorecard/fs_ranking_list_single.dart)

| 위치 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| "me" 줄 글자색 `_brand` | #22BB5F (인스턴스 덮어쓰기, 변수 연결 없음) | FsColors.actionPrimary | Color — contents/brand 생성 + 시안 변수 연결 |
| 순위 칸 `_rankWidth` | 폭 28 | 숫자 28 | Size — 순위 칸 폭 |
| 닉네임 `_nicknameMaxWidth` | max-w 150 | 숫자 150 | Size — 닉네임 최대 폭 |
| 행운 아이콘 `_iconSize` | 16 | 숫자 16 | Size — 아이콘 16 |
| separatorDot `_dotSize` | 2 | 숫자 2 | Size — 구분 점 2 |

## 클럽(길드) · 공통 홈 (lib/screens/common/)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| H1 · contents/common_home_cards.dart PodiumCard | 1위 카드 테두리 gray/800 (Primitive) | FsRawColors.grey800 | Color — 강조 테두리 Semantic (border/inverse 등) |
| H1 · 글자 전반 | 보조 글자 gray/600 #555F67 (Primitive 연결) | FsColors.contentsSecondary (#6C7883) | 시안을 contents/secondary 로 정리하거나 Semantic 추가 |
| H1 · contents/club_bottom_navigation.dart | 뒤로 원 50 · 탭 바 58 · 탭 폭 56 · 아이콘 24 | 숫자 | Size — 클럽 앱 하단 탭 (허브 Bottom Navigation 변형 결정 필요) |
| H1 · contents/common_home_cards.dart | 엠블럼 48 · 40, 시상대 카드 폭 110, 순위 원 20, 자리 표시 16 | 숫자 | Size — 엠블럼 · 카드 폭 |
| H1 · contents/club_bottom_navigation.dart | 탭 라벨 bold/c2 행간 100% (높이 11) | FsTypography.boldC2L13 (행간 13) | Typography — bold/c2 행간 100% |
| B3 · notification_list_view.dart | 안 읽음 점 gray/800 | FsRawColors.grey800 | Color — 안 읽음 표시 Semantic |
| B3 · notification_list_view.dart | 안 읽음 행 바탕 gray/100 | FsColors.contentsMuted | 시안을 Semantic(action/secondary-alt 등)으로 정리 |
| B3 · B3-1 · 빈 벨 · 체크 아이콘 | iconmonstr bell-thin 28 · check-mark-thin 14 | assets/fs/icons/bellThin.svg · checkMarkThin.svg | 허브 Icons 등록 또는 허브 아이콘으로 교체 (결정 필요) |
| B3 · 알림 행 첫 줄 | 클럽명 칸 폭 65 고정(두 줄로 꺾임) | 한 줄 Wrap | 시안 의도 확인 (결정 필요) |
| B3-1 · 받는 알림 4번째 줄 | 375 폭에서 한 줄 | 360 폭에서 두 줄 | 화면 폭 360 기준 차이 (남은 차이) |

## 클럽(길드) · 랭킹 (lib/screens/ranking/)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| C3-1 · region_top_view.dart _Tile | 지역 1위 타일 테두리 gray/400 #87929C · 엠블럼 자리 점선 gray/400 | FsRawColors.grey400 | Color — 보조 테두리 Semantic (border/tertiary #ADB9C2 와 다름) |
| C3-1 · region_top_view.dart _Tile | 내 지역 타일 테두리 gray/800 | FsRawColors.grey800 | Color — 강조 테두리 Semantic (H1 시상대와 같은 요청) |
| C3-1 · region_top_view.dart _MyRegionCard | 바탕 primary-green/50 #F4FCF7 · 테두리 contents/brand-muted #D3F1DF | FsRawColors.green50 · FsColors.actionPrimaryDisabled | Color — 브랜드 옅은 바탕 · 테두리 Semantic |
| C3-1 · region_top_view.dart _TileMap | 타일 62 × 52 (375 폭 기준 5열) | 폭은 나눠 쓰고 높이 52 숫자 | Size — 타일 높이, 360 폭 기준 타일 폭 (남은 차이) |
| C3-1 · 타일 지도 | 허브에 맞는 컴포넌트 없음 | 화면 부분(_TileMap)으로 그림 | 허브 컴포넌트로 올릴지 (결정 필요) |
| H2 · contents/ranking_parts.dart RankRow | 순위 칸 22 · 등락 칸 26 · 엠블럼 32, 순위 원 22 | 숫자 | Size — 순위 행 칸 폭 · 엠블럼 |
| H2 · 빈 상태 시계 아이콘 | iconmonstr clock-thin 28 | assets/fs/icons/clockThin.svg | 허브 Icons 등록 또는 허브 아이콘으로 교체 (결정 필요) |
| H2 · 시안 파란 메모 | '… 총 30행' 설명 글 | 그리지 않음 — 샘플 행만 | 남은 차이 |
| H2 · 우리 클럽 고정 바 | 본문 맨 끝에 놓임 | 스크롤 밖 아래에 고정 | 시안 의도(고정 바) 대로 — 짧은 목록에서 위쪽에 빈 칸이 생김 (남은 차이) |

## 클럽(길드) · 탐색 (lib/screens/explore/)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| A1 · A1-1 · contents/explore_parts.dart ExploreHeader | 앱 헤더 높이 52 · 목록/지도 세그먼트 칩 | 높이 52 숫자 · FsFilter 칩 | Size — 헤더 높이 (허브 FsAppBar 60 과 다름), 세그먼트 칸이 있는 앱바 허브 컴포넌트 (결정 필요) |
| A1 · ExploreHeader | 뒤로 '<' 글자 | 허브 뒤로 아이콘 appbarArrowBack | 남은 차이 |
| A1 · ExploreHeader | 제목 가운데 정렬 (375 폭) | 360 폭에서 넘쳐서 뒤로 아이콘 ~ 오른쪽 묶음 사이 가운데 | 남은 차이 |
| A1 · contents/explore_parts.dart ClubCard | 내 클럽 테두리 gray/800 | FsRawColors.grey800 | Color — 강조 테두리 Semantic (H1 · C3-1 과 같은 요청) |
| A1 · 정렬 칩 | 시안 프레임 h28 에 칩이 잘림 | 칩을 다 그림 | 남은 차이 |
| A1 · A1-1 · 새 아이콘 | iconmonstr refresh(초록) · user-male-thin · shop-3 | assets/fs/icons/refresh.svg · userMaleThin.svg · shop3.svg | 허브 Icons 등록 또는 허브 아이콘으로 교체 (결정 필요) |
| A1-1 · club_map_view.dart | 지도 | 자리 표시(contents/muted 바탕 + '지도') — 실제 지도 SDK 는 앱에서 | 남은 차이 |
| A1-1 · club_map_view.dart _StoreMarker | 마커 테두리 gray/800 · gray/400, 고른 마커 테두리 3 | FsRawColors.grey800 · grey400, 숫자 3 | Color — 마커 테두리 Semantic, Stroke — 굵은 테두리 3 |
| A1-1 · club_map_view.dart _RegionMarker · _Hint | 시·도 원 · 검은 말풍선 gray/800 | FsRawColors.grey800 | Color — 진한 바탕 Semantic |
| A1-1 · 떠 있는 칩 · 마커 | 위치는 시안 좌표 ÷ 지도 375 × 760 | 비율로 배치 | 남은 차이 (지도 SDK 붙이면 실제 좌표) |
| A1-1 · 시안 파란 메모 | 동작 설명 글 | 그리지 않음 | 남은 차이 |
| A1-S · A1-1a/b/c · explore_sheets.dart | 시트 뒤 딤 | 골든에는 딤 없음 (미리보기는 시스템 바텀시트 딤) | 남은 차이 |
| A1-1b · RegionInfoSheet | 지역 행 앞 동그라미 아이콘 | 그리지 않음 | 아이콘 정해지면 추가 (결정 필요) |

### 탐색 · 클럽 만들기 (A3 · A3 만들 수 없음)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| A3 · 아이콘 | iconmonstr 틀 11종 · golf-1/2 · plus/minus-thin | assets/fs/icons/emblem/*.svg (FsAssets.emblem* · plusThin · minusThin) | 허브 Icons 등록 또는 엠블럼 에셋 세트로 따로 관리 (결정 필요) |
| A3 · club_create_view.dart | 칸 36 · 색 동그라미 24 · 칩 높이 38 · 미리보기 원 72 · 빈 상태 위아래 48 | 숫자 | Size — 엠블럼 편집 칸 크기 |
| A3 · 고른 칸 · 미리보기 원 | 틀 고른 칸 테두리 gray/800 2 · 색 고른 칸 gray/900 3 · 미리보기 gray/800 바탕 + gray/400 테두리 3 | FsRawColors.grey800 · grey400 · contentsPrimary, 숫자 2 · 3 | Color · Stroke — 선택 테두리 |
| A3 · 미리보기 글자 · 심볼 글자 칸 | Regular 24 · Regular 7 | regular/h3(18) · regular/c3(10) 로 대신 — '알바트로스' 가 칸에서 잘림 | Typography — 큰 엠블럼 글자 · 아주 작은 글자 |
| A3 · 색 목록 | 시안은 회색 자리 표시 (남색 · 검정 · 흰색만 색) | 샘플도 같게 — 실제 12색 값은 아직 없음 | Color — 엠블럼 팔레트 12색 (결정 필요) |
| A3 · 격자 줄 수 | 375 폭에서 한 줄 8칸 (36 × 8 + 6 × 7) | 360 폭에서 한 줄 7칸 · 색은 9칸 | 남은 차이 (폭 차이) |
| A3 · '✓ 글자' 칩 | '✓' | 골든 서체에 글리프가 없어 빈칸 | 체크 아이콘으로 바꿀지 (결정 필요) |
| A3 · 시안 파란 메모 | '… 아이콘 버튼 총 40개(한 줄 8개)' | 그리지 않음 — 샘플은 시안에 그려진 14칸만 | 남은 차이 |
| A3 · 골든 높이 | 프레임 1515 | 360 폭에서 격자가 한 줄씩 늘어 맨 아래 안내 글이 고정 버튼 뒤로 감 (스크롤하면 보임) | 남은 차이 |
| A3 · 아래 버튼 | '클럽 만들기' 회색 (입력 전) | FsButton grey — 입력 다 되면 초록으로 바꾸는 건 앱 몫 | 확인만 |
| 허브 FsButton | 폭을 채울 때만 글자 가운데 | A2 묶음의 Container alignment 를 Row mainAxisAlignment 로 바꿈 — 느슨한 폭에서는 다시 글자 폭만큼 (B4 골든이 원래대로 돌아옴) | 허브 반영 확인 |

### 탐색 · 클럽 상세 (A2 · A2-M · A2-R · A2-1 · A2-C)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| A2 · 앱바 | 오른쪽 둘째 아이콘 appbarList (Instance Swap) | 허브 FsAppBar 에 `iconRight2nd` 변수 추가 (기본 appbarClose) | 허브 반영 확인 (결정 필요) |
| A2 · 앱바 아이콘 | appbar/appbarShare · appbar/appbarList | assets/fs/appbar/appbarShare.svg (마스크 안쪽 선을 빼고 evenodd 채움) · appbarList.svg (line · dot 두 조각을 한 장으로) | 허브 Icons 원본 에셋 받기 — 공유 아이콘 선이 시안보다 조금 얇음 (남은 차이) |
| A2 · 이달의 멤버 · 대회 빈 상태 | iconmonstr trophy-3 · inbox-thin | assets/fs/icons/trophy3.svg · inboxThin.svg | 허브 Icons 등록 또는 허브 아이콘으로 교체 (결정 필요) |
| A2 · 클럽 이름 | bold/h1 (20 · lh 30) | FsTypography.boldH1 새로 추가 | 가이드 값 그대로 — 확인만 |
| A2 · contents/club_detail_parts.dart InfoTable | 라벨 칸 80 | 숫자 80 | Size — 정보 표 라벨 폭 |
| A2 · 보조 글자 | gray/600 #555F67 | FsColors.contentsSecondary (#6C7883) | H1 과 같은 요청 |
| A2-M · 대회 '진행 중' 배지 | Code Connect 값 Grey900, 시안 렌더는 초록 | FsBadgeColor.brand (렌더 기준) | 시안 인스턴스 색 정리 (결정 필요) |
| A2 · 소개 글 | '—'(em dash) | 골든 서체(Spoqa)에 글리프가 없어 빈칸으로 그려짐 (A1 판교 테크노 골프도 같음) | 문구를 '-' 로 바꿀지 (결정 필요) |
| A2-R · A2-C 본문 | '소개 · 정보 표 … (축약)' 회색 상자 | 프로필만 그림 — 본문 칸은 비울 수 있게 함 | 남은 차이 (약속 승인 때 정함) |
| A2-1 · 시트 | 제목 아래 본문 위 여백 20 | 허브 FsBottomSheet 기본 여백 | 남은 차이 (허브 시트 공통) |
| A2-1 · A2-C | 시트 · 팝업 뒤 딤 | 골든에는 딤 없음 (미리보기는 시스템 딤) | 남은 차이 |
| 허브 FsButton | 폭을 채울 때 글자 가운데 (justify-center) | Container alignment center 추가 — H1 · B4 · A1 골든도 글자가 가운데로 바뀜 | 허브 반영 확인 |

## 클럽(길드) · 공유 · 신고 (lib/screens/share/)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| G1 · 허브 FsRadio | toggle/radioOff · radioOn 에셋 | 허브 에셋 폴더에 둘 다 없었음 — 시안 81:551 · 81:550 에서 받아 넣음 (radioOn 은 A3 묶음에서) | 허브 원본과 같은지 확인 |
| G1 · G2 · 시트 | 제목 아래 본문 위 여백 20 · 시트 뒤 딤 | 허브 FsBottomSheet 기본 여백 · 골든 딤 없음 | 남은 차이 (허브 시트 공통) |
| G2 · 아래 버튼 | '추가 가입' (A2 하단 버튼 문구가 복사된 것으로 보임) | 시안 그대로 | 문구 정하기 (결정 필요) |
| G2 · 링크 복사 버튼 | 아이콘 calendar | FsButton withIcon 기본 아이콘(calendar) 그대로 | 링크 아이콘으로 바꿀지 (결정 필요) |
| G2-1 · share_preview_view.dart | 엠블럼 80 · 주소창 점 14 | 숫자 | Size — 큰 엠블럼 · 자리 표시 점 |
| G2-1 · 정보 표 | '이번 달 전국 순위' 라벨이 칸 80 에서 두 줄 | 시안 그대로 두 줄 | 라벨 폭 또는 문구 (결정 필요) |
| G2-1 · 정보 표 카드 | 행 사이 gap 6 | gap 없음 (A2 InfoTable 재사용) | 남은 차이 |
| G2 · G2-1 · 소개 글 | '—'(em dash) | 골든 서체에 글리프 없음 — 빈칸 | A2 와 같은 결정 |

## 클럽(길드) · 탐색 · 초대 코드 (lib/screens/explore/invite_code_sheet.dart)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| A4 · A4-L · 시트 contents | 위 20 · 아래 30 (허브 bottomsheet contents 슬롯) | 화면 쪽에서 Padding (paddingContainerSm · Md) — 허브 FsBottomSheet 에는 없음 | 허브 시트에 넣을지 (A2-1 · G1 · G2 도 같은 차이) |
| A4 · A4-L · 배경 | A1 탐색 화면 위 딤 | 골든은 회색 무대 · 미리보기는 A1 에서 '초대 코드 입력' 탭 → 시트 | 남은 차이 |
| A4-L · 아래 버튼 | '이미 가입한 클럽이에요 · 홈으로' (가입한 클럽 상태만 그림) | 시안 그대로 · 아직 가입 안 한 클럽의 버튼 문구는 시안 없음 | 문구 정하기 (결정 필요) |
| A4 · 입력란 | 코드 'GNBD-4821' 이 placeholder 색 | FsInputDefault placeholder 로 둠 | 남은 차이 |
| A4-L · 미리보기 카드 | gray/200 테두리 · 엠블럼 44 | borderSecondary · EmblemPlaceholder(44) — G2 카드와 같은 생김 | 공통 카드로 묶을지 |

## 클럽(길드) · 공통 홈 새 공지 (H1-N · lib/screens/common/)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| H1-N · 알림 배지 '3' | 헤더 밖 절대 위치로 겹친 FsBadge (81:4219) | 앱바 위 Stack · Positioned top 8 · right 10 (숫자) | 허브 FsAppBar 에 아이콘 배지 슬롯 (결정 필요) |
| H1-N · 공지 줄 | bold/c0 · gray/900 | boldC0L12 · contentsPrimary (hasNewNotice) | — |
| H1-N · 프레임 아래쪽 | 'H1과 같은 틀' 축약 상자 | H1 기본 화면 그대로 그림 (골든 높이 922) | 남은 차이 |
| B4-W | 41:694 | 07bda90 (B4 묶음) 에서 이미 반영 — 이번 묶음 변경 없음 | — |

## 클럽(길드) · 내 클럽 홈 (lib/screens/club_home/ — B1 · B1-N)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| B1 · 커버 | 회색 자리 240 (#ECEFF1) · 투명 앱바 | contentsMuted · 높이 숫자 240 · FsAppBar transparentLight | Size — 커버 높이 · 커버 이미지 정하기 |
| B1 · 제목 | '강남 버디클럽 ⌄' + 대표 배지 (제목 옆) | 허브 앱바 제목을 끄고 Row 로 덮어 그림 · ⌄ 는 sortBlackMore 아이콘 | 허브 FsAppBar 제목 슬롯 (결정 필요) |
| B1 · 대표 배지 | Code Connect Grey300 · 그림은 초록 | FsBadge brand (그림 따름 — A2 '진행 중' 과 같은 결정) | 색 정하기 (결정 필요) |
| B1 · 운영진+ 표시 | 공지 쓰기 · … · 대회 개설을 파란 점선 상자 + '운영진+' 배지로 묶음 | 시안 주석으로 보고 점선 · 배지는 그리지 않음. isStaff 일 때만 동작 보임 (미리보기 member 상태는 숨김) | 권한 표시 방식 (결정 필요) |
| B1 · 아이콘 자리 | 'ph' 회색 원 14 · 20 (공지 쓰기 · 대회 개설 · 활동 종류) | contentsMuted 원 · 숫자 | 아이콘 정하기 |
| B1 · 고정 공지 핀 | icon/location-pin-thin 14 | 시안에서 받아 assets/fs/icons/locationPinThin.svg | 허브 아이콘 등록 |
| B1 · 리더보드 알약 | 테두리 gray/600 #555F67 | contentsSecondary 테두리 (#6C7883) | Color — 테두리 gray/600 Semantic |
| B1 · 활동 '… 총 10개' | 파란 주석 글 | 그리지 않음 (최대 10개라는 기획 주석) | — |
| B1 · 하단 탭 | '탐색' (H1 은 '발견') | 시안 그대로 '탐색' | 탭 이름 하나로 (결정 필요) |
| B1-N · 본문 | 조사 기록은 '니…' 에서 끊김 | 샘플은 '니어리스트' 까지 채움 | 본문 문구 확인 |
| B1-N · 배경 | B1 위 딤 (앱바 Left · 커버 없음) | 골든은 회색 무대 · 미리보기는 B1 공지 탭 → 팝업 | 남은 차이 |

## 클럽(길드) · 내 클럽 홈 2 (lib/screens/club_home/ — B2 · F5)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| B2 · 시트 contents | 위 20 · 아래 30 | A4 와 같이 화면 쪽 Padding | 허브 시트에 넣을지 (A4 와 같은 결정) |
| B2 · 지금 클럽 표시 | 'ph' 회색 원 안 '체크' 글자 20 | 허브 checkMarkThin 아이콘 20 | 아이콘 확인 |
| B2 · 엠블럼 | 회색 원 36 · '엠블럼' 글자 | 숫자 36 · regularC3L13 | Size — 작은 엠블럼 원 |
| B2 · 대표 배지 | Code Connect Grey300 · 그림도 회색 | FsBadge grey300 (B1 커버의 초록과 다름) | 대표 배지 색 하나로 (결정 필요) |
| B2 · 대표 클럽 바꾸기 | '2개 이상 소속일 때만 보임 → F4' 파란 주석 | changePrimaryText 가 null 이면 숨김 · 주석은 그리지 않음 | — |
| B2 · 메뉴 아이콘 | 'ph' 회색 원 20 | contentsMuted 원 | 아이콘 정하기 |
| F5 · 본문 상자 | 회색 바탕 gray/50 · gray/200 테두리 · 글자 수 상자 안 오른쪽 아래 · 높이 160 | 허브 FsInputBox (흰 바탕 · 글자 수 상자 아래) · height 160 | 허브 상자 입력 변형 (결정 필요) |
| F5 · 본문 placeholder | gray/600 | 허브 FsInputBox placeholder 색 (contentsTertiary) | 남은 차이 |
| F5 · '…' 메뉴 | 흰 카드 · radius 10 · 그림자 0 4 7 6% · 칸 아이콘 User Icon 12 · 글자 gray/800 | 숫자 radius · 그림자 · 시안 아이콘 받아 userSolid12 · FsRawColors.grey800 | Radius 10 · Shadow — 메뉴 · 메뉴 아이콘 정하기 |
| F5 · '…' 메뉴 자리 | 목록 사이에 끼워 그림 (아래 줄이 밀림) | 열린 줄 아래에 끼워 그림 — 실제 앱은 겹쳐 뜨는 메뉴로 | 남은 차이 |
| F5 · 메뉴 주석 | '고정 안 된 공지는 수정 · 홈 맨 위에 고정 · 삭제' | 샘플 menuTextList 로 반영 · 주석은 그리지 않음 | — |

## 클럽(길드) · 공지 신고 · 공지 지우기 (G1-N · F5-D)

| 화면 · 파일 | 시안 값 | 지금 쓴 것 | 요청할 토큰 |
|---|---|---|---|
| G1-N · share_sheets.dart ReportSheet | G1 과 같은 시트 · 대상 줄만 '“11월 월례회 안내” (공지)' | G1 ReportSheet 그대로 · 샘플 reportNotice 만 추가 | — |
| G1-N (G1 공통) · 시트 간격 | contents 위 20 · 아래 30 · 묶음 사이 18 | 허브 시트 기본 여백 · 묶음 사이 10 (G1 과 같음) | 허브 시트 contents 여백 (A4 · B2 와 같은 결정) |
| G1-N (G1 공통) · 한 줄 입력 | 아래 글자 수 '0/60' | 허브 FsInputDefault hasFoot false — 글자 수 없음 | 남은 차이 (G1 도 같음) |
| G1-N (G1 공통) · 아래 버튼 | 취소 = 흰 바탕 얇은 테두리 · 신고하기 = 이유 고르기 전 연초록(primary-disabled) | 허브 FsBottomSheet 두 버튼 (취소 회색 · 신고하기 초록) — 허브 시트에 버튼 disabled 없음 | 허브 시트 버튼 disabled · 취소 버튼 모양 (결정 필요) |
| F5-D · notice_delete_popup.dart | 제목만 있는 확인창 · 취소 · 삭제 | FsPopup (A2-C 와 같은 틀) | — |
| F5-D · 배경 | F5 위 딤 | 골든은 회색 무대 · 미리보기는 F5 '…' → 삭제 → 팝업 | 남은 차이 |

## D1 대회 목록 (19:749 · 19:856)

- 커버(`ClubCover`)를 B1과 함께 쓰도록 `club_home/contents/club_cover.dart`로 뺐다. D1 시안은 아래 클럽 탭바(ClubBottomNavigation)가 없어 그리지 않았다 — B1과 맞출지 결정 필요.
- 운영진 개설 카드 '+ 대회 개설' 버튼: 시안 h42 · 좌우 16 · boldH6. 허브 `FsButton(size: sm)`으로 대신했다 (크기 토큰 대기).
- 카드 높이 시안 142 고정 → 내용 높이로 그렸다. 카드 안 간격 6은 `gapContentsMd`로 맞췄다.
- '진행 예정' 필터 시안이 없어 미리보기에서는 '진행 중' 목록을 그대로 보여 준다.
- '진행 중 2개' 주석(점선)은 와이어프레임 표시로 보고 그리지 않았다.

## D2 대회 상세 (19:408) · D3 대회 결과 (19:486)

- 시안 icon/award-12 · icon/download-thin을 `assets/fs/icons/`에 받아 `FsAssets.award12` · `downloadThin`으로 넣었다 (허브 아이콘 대기).
- D2 리더보드 '…' · '총 15개 (1~3위는 메달 원, 내 행 강조)' 파란 글은 와이어프레임 주석으로 보고 그리지 않았다. 다만 주석은 '1~3위 메달 원'이라는데 시안 D2 줄은 숫자만 있다 — D3처럼 원으로 그릴지 결정 필요.
- D2 아래 고정 '내 순위' 영역: 참가 전이면 숨긴다(`myRank: null`)로 두었다. 참가 전 문구 시안 필요.
- D3 결과 CSV 내려받기(운영진+ 점선)는 운영진일 때만 앱바 오른쪽 첫 아이콘으로 그렸다. 시안 아이콘 20 → 앱바 24 칸.
- D3 순위 1~3위 원: 시안 gray/100 바탕 · gray/600 글자 24 — 랭킹 `RankCircle`(border 회색 · 진한 글자)과 색이 달라 따로 그렸다. 하나로 맞출지 결정 필요.
- D3 포인트 열 '–'(en dash): Spoqa Han Sans Neo에 글리프가 없어 골든에는 빈칸으로 찍힌다 (기기에서는 시스템 글꼴로 대체). 데모 값이라 문구 그대로 두었다.

## D4 대회 개설 (19:611) · D5 대회 개설 확인 (19:655)

- 허브 `FsTextfield`(드롭다운 · 지우기 · 눈 아이콘)가 `assets/fs/input/`을 찾는데 폴더가 없어 드롭다운 화살표가 안 그려지고 있었다. 시안 arrow/filled(Down)와 같은 `filledDown.svg`만 `assets/fs/input/`에 두고 pubspec에 등록했다 → A2 탐색 · A3 클럽 만들기 골든도 화살표가 생겨 갱신. `trailing` · `eyeOn` · `eyeOff` · `searchSm`은 아직 없다 (허브 에셋 대기).
- 칩(홀 · 경기 방식 · 시상): 허브에 '고르는 칩'이 없어 `CompetitionChoiceChip`으로 그렸다 (높이 38 · 테두리 thin · 고르면 초록). A3 '✓ 글자' 칩과 같은 생김이라 허브 컴포넌트로 올릴지 결정 필요.
- 날짜 칸 높이 44 · 참가 횟수 −/+ 칸 32는 토큰이 없어 숫자로 두었다.
- 파란 주석('기본 선택 신페리오(확인)' · '다중 선택 칩. 줄바꿈은 3개 + 2개')은 그리지 않았다. 시상 칩이 시안엔 3개뿐이라 '3개 + 2개' 줄바꿈은 데이터가 늘면 Wrap으로 따라간다.
- D5 '수정' 버튼 폭 104 · 버튼 글자: 시안 '대회 개설'은 14 굵게인데 허브 lg 버튼(16)으로 그렸다.
- D4 '다음'은 시안대로 비활성(연초록)이라 누를 수 없다. 미리보기에서 D5는 목록에서 바로 연다. 다 채운 상태(활성) 시안 필요.

## D2-M · D2-C · D3-S · D4-P · D4-M · D4-S (대회 오버레이 · 멤버 상태)

- D2-M 참가 전 '내 순위' 영역: 시안대로 '아직 안 쳤어요'(regularH8 · 회색)를 `myRankEmptyText`로 그렸다. 일반 멤버는 앱바 '…'(대회 취소 메뉴)를 숨긴다(`hasMenu: false`).
- D2-C 대회 취소 확인은 허브 `FsPopup`(설명 있음)으로 그렸다. '대회 취소' 버튼이 시안에선 초록인데 위험 동작이라 빨강 버튼이 필요할지 결정 필요.
- D3-S 공유 시트 '링크 복사'는 시안 초록 꽉찬 버튼 · '초대 링크 만들기'는 선 버튼. G2 공유 시트(`ShareSheet` — 흰 버튼 + 아이콘)와 생김이 달라 따로 그렸다. 하나로 맞출지 결정 필요.
- D4-P 날짜 선택기: 허브 `FsCalendar`는 폭 318 · 칸 42라 시안(폭 311 · 칸 38×36)과 달라 `CompetitionDatePicker`로 따로 그렸다. 연필 아이콘은 `assets/fs/icons/pencilThin.svg`로 받았다 (허브 아이콘 대기). 달 이름 뒤 '▾'는 Spoqa에 글리프가 없어 골든에 안 찍힌다.
- D4-M 코스 드롭다운 목록: 줄 높이 44 · 그림자(0,4 · 흐림 6 · 18%) 토큰이 없어 숫자로 두었다. 허브 드롭다운 목록 컴포넌트가 생기면 바꾼다.
- D4-S 매장 고르기 시트: A1-S 기준 매장 시트(`StoreSelectSheet` — 28 네모 썸네일)와 달리 32 원 썸네일 · 줄 높이 52라 `CompetitionStoreSheet`로 따로 그렸다. 두 시트를 하나로 맞출지 결정 필요.

## C1 · C2 · C-P · C4 · C1-H 내부 랭킹 (20:153 · 20:308 · 20:487 · 20:556 · 37:1357)

- 커버 `ClubCover`에 `hasDownload`(운영진 CSV 아이콘)를 더했다. 아이콘이 붙으면 시안대로 제목이 가운데가 아니라 뒤로 아이콘 옆(왼쪽 50)으로 붙고, 배지 뒤 18에 아이콘 24가 온다. B1 · D1은 그대로 가운데.
- '운영진+' 점선 상자 · 파란 '…' · '… 총 16개' 등은 와이어프레임 주석이라 그리지 않았다. 커버의 '대표' 배지가 시안은 연회색인데 B1부터 허브 brand 배지로 그려 왔다 — 맞출지 결정 필요.
- 기간 칩(주간 · 월간 · 전체)과 C4 칩은 D4와 같은 38 알약이라 `CompetitionChoiceChip`을 같이 썼다. 허브 고르는 칩이 생기면 바꾼다.
- 부문 탭: 글자 13 · 아래 2 선(gray/800)으로 허브 탭과 달라 `ClubRankCategoryTab`으로 그렸다. 이름 옆 점 5와 안내 줄 앞 점 5는 gray/800인데 토큰이 없어 `FsRawColors.grey800`을 썼다.
- 순위 1~3위 원: 24 · gray/100 바탕 · gray/600 글자 10. D3 원과 같고 랭킹 `RankCircle`(gray/200)과는 다르다 — 하나로 맞출지 결정 필요. gray/600은 `contentsSecondary`(#6C7883)로 그렸다.
- '지난 랭킹' 앞 14 회색 원 · C-P '체크' 20 원은 시안 자리 표시라 지난 랭킹은 원 그대로, 체크는 `checkMarkThin` 아이콘으로 대신했다 (아이콘 대기).
- 'NEW' 등락 칸: 시안은 폭이 글자만큼이라 이름이 6 왼쪽으로 붙는데, 다른 줄과 맞추려고 28 고정으로 그렸다.
- 설명 '(순위 인원 − 내 순위 + 1)'의 '−'(U+2212)와 등락 '–'(en dash)는 Spoqa에 글리프가 없어 골든에 빈칸으로 찍힌다 (기기에서는 시스템 글꼴로 대체).
- C4: 구분선 아래(기간 · 부문)는 라디오 선택에 따라 바뀐다는 주석이 있어 '내부 랭킹' 상태만 그렸다. '대회 결과' · '활동 점수'를 골랐을 때의 시안이 필요하다. 저장 버튼은 허브 lg 버튼(54)이다.

## D1-U · D1-C · D2-U · D2-X · D4-E (대회 상태 변형 · 42:927 · 42:1027 · 42:700 · 42:1129 · 42:798)

- 모두 D1 · D2 · D4 화면 뷰의 상태 값으로 그렸다 (새 화면 없음). 진행 예정 · 취소됨 상세는 첫 배지가 연회색이라 `isFirstBadgeDark: false`.
- D2-U 리더보드 빈 상태: 시안 empty/list(42)를 `assets/fs/icons/emptyList.svg`로 받아 `CompetitionEmptyState`로 그렸다 (허브 빈 상태 컴포넌트 대기).
- D2-U '…' 메뉴: 흰 바탕 · gray/600 테두리 1 · 폭 140 · 13 글자 — 허브 메뉴(드롭다운 목록) 컴포넌트가 없어 `CompetitionMenuPopover`로 그렸다. 시안의 앱바 아이콘은 '목록'(appbar/list)인데 메뉴 이름은 '…' — 아이콘을 바꿀지 결정 필요. 진행 중 대회(D2)의 메뉴 항목은 시안이 없어 미리보기에서는 같은 '대회 수정 · 대회 취소'를 띄운다.
- 토스트: 허브 `FsToast`를 썼다. D2-U는 시안대로 아래 고정 영역 바로 위(8)에, D1-C는 시안 위치(긴 화면 중간)가 아니라 허브 자리(아래 40)에 띄운다.
- D2-X 취소됨: 아래 '내 순위' 영역과 메뉴 아이콘이 없다. 앱바 긴 제목은 360 폭에서 말줄임된다.
- D4-E 대회 수정: '매장 아래 안내'와 '참가 대상 아래 회색 글'이 없어 두 값을 선택(`String?`)으로 바꿨다. 대회 이름은 시안이 회색(placeholder 색)이라 입력값이 아닌 placeholder로 그렸다 — 실제로는 기존 값이 채워진 상태여야 한다. '시상 안 함(시상 없음)' 파란 주석은 그리지 않았다.

## B1-P · F5-X · B2-R (내 클럽 상태 변형 · 43:715 · 43:870 · 43:925)

- B1-P · F5-X는 B1 · F5 화면 뷰에 `toastText`만 더한 상태다. B1-P 토스트는 시안대로 하단 탭 위(아래 40 + 탭 58)에, F5-X는 허브 자리(아래 40)에 띄운다 — 시안 F5-X는 아래 22라 허브 위치와 다르다.
- 공지 카드 '…' 옆 '운영진+' 점선 · 파란 '… 총 10개' 주석은 그리지 않았다.
- B2-R 변경 예정 안내 상자: 시안 값이 토큰이 아닌 원래 값(#ECEFF1 · #D0D7DC · #555F67 · 8 · 12/10)이라 가까운 토큰(contentsMuted · borderSecondary · contentsSecondary · radius md)으로 그렸다. '달력' 16 네모는 아이콘 자리라 회색 네모로 두었다 (아이콘 대기).
- B2-R '12월부터 대표'는 클럽 줄의 연회색 배지 자리를 그대로 썼다. '신청 대기 중에도 그대로 → F4-R(WF 3)' 파란 주석은 그리지 않았다.

## E1 · E1-1 · E2 · E3 (멤버 · 18:1281 · 36:555 · 18:1506 · 18:1947 · 18:1656)

- 프로필 · 아이콘 자리(원 40 · 44 · 28 · 18 · 16)는 `CirclePlaceholder`로 그렸다. 시안 안 글자 8은 토큰이 없어 엠블럼 자리와 같은 10(regularC3L13)으로 썼다 (사진 · 아이콘 대기).
- '운영진+' · '마스터' 점선 상자와 파란 꼬리표, '… 멤버 그룹 총 14명', '… 총 2건', 부문 칩 설명 같은 파란 주석은 그리지 않았다. 상자 안쪽 8 여백도 함께 빠져 E3 동작 줄이 시안보다 왼쪽으로 8 붙는다.
- E1 커버 제목 · '대표' 배지는 B1과 같은 `ClubCover`라 시안(왼쪽 · 연회색)과 다르다 — B1부터 있던 차이.
- E1-1 시안은 시트를 끝까지 펼친 1459 높이다. 허브 시트 최대 높이(document 630)를 넘어 앱에서는 안쪽이 스크롤된다. 골든은 시트(`member_detail_sheet_default`)와 펼친 안쪽(`member_detail_content_unrolled`) 두 장.
- E1-1 프로필 오른쪽 'X'는 시안 자리 글자 그대로 두었다 (아이콘 대기). 이름 옆 '엠' 18 원도 자리 표시.
- E1-1 기여 막대 채움 gray/800은 토큰이 없어 `FsRawColors.grey800`, 바탕은 gray/100(`contentsMuted`). 채움 폭은 비율(`shareRatio`)로 받는다 — 시안 48/335 ≈ 14%.
- E1-1 '강퇴하기' 빨간 글씨 선 버튼: 허브 `FsButton`에 위험 색이 없어 같은 생김(42 · 얇은 선 · 둥근 md)으로 따로 그렸다 (허브 변형 대기). '>' 화살표도 글자 그대로 (아이콘 대기).
- 'n라운드' · 'n타' · 'n회'는 시안 자리 값 그대로 두었다.
- E2 '거절' 버튼은 허브 sm 선 버튼을 글자 폭대로, '승인'은 나머지 폭으로 그렸다.

## E3-K · E3-M · E3-A · E3-D · G1-M (멤버 확인창 · 18:1779 · 18:1908 · 36:131 · 36:264 · 36:397)

- 네 확인창은 허브 `FsPopup`(제목 · 설명 · 취소 · 확인) 한 생김이라 `MemberConfirmPopup` 하나에 값만 바꿔 쓴다. D2-C `CompetitionCancelPopup`과 같은 모양 — 화면 뷰 이름만 다르다.
- E3-K '강퇴하기' 확인 버튼이 시안은 초록(primary)이다. 위험 동작인데 빨강이 아닌 게 맞는지 결정 필요.
- G1-M 신고 시트는 G1 `ReportSheet`에 `inputMaxLength`(60)만 더했다. 입력란 아래 '0/60'은 허브 입력란 발(foot) 글자 수로 그렸는데, 시안보다 크고(허브 발 글자) 입력란과 사이가 12로 넓다. 글자 수는 시안 문구대로 '0/60' 고정 — 입력에 따라 바뀌게 하려면 허브의 '…자' 꼴을 쓸지 결정 필요.
- 미리보기: E3 시트 동작 → E3-A · E3-M · E3-K, E1-1 마스터 버튼 → E3-D · E3-M · E3-K, 신고하기 → G1-M으로 이어진다.

## F1 · F1-I · F2 · F3 (클럽 설정 · 19:82 · 36:681 · 19:225 · 19:263 · 19:324)

- 새 아이콘(iconmonstr, 시안에서 받음): megaphone1 · signInThin · taskListLined · trashCanThin · logOut8 · emblem/gearThin. 별 · 벨 · 매장 · 리본은 기존 자산을 썼다 (허브 아이콘 대기).
- F1 행: 위아래 10 · 아이콘 칸 28(그림 22) · '>' 글자 화살표(아이콘 대기). '클럽 정보' 앞 '엠' 원은 시안 자리 표시 그대로. '운영진+' · '마스터' 점선 상자 · 파란 꼬리표는 주석이라 그리지 않아 묶음 제목이 상자 안 8 여백 · 높이 36 없이 붙는다.
- F1 마스터의 '클럽 탈퇴'는 회색 글자 · 화살표 없음(누를 수 없음)으로 그렸다. 일반 멤버(36:681)는 같은 자리에 허브 sm 선 버튼 '클럽 탈퇴'.
- F1-I: A3 클럽 만들기와 같은 항목이지만 시안이 자리 표시로 그려져 있어(심볼 = 빈 회색 칸, 색 = 이름이 적힌 회색 원 27) 그대로 따랐다. 실제 색 · 심볼 그림은 A3처럼 바꿔야 한다 (색 토큰 · 심볼 자산 대기). 고른 칸 테두리 gray/800은 `FsRawColors.grey800`. 틀 11번째가 A3는 '리본'(award6), F1-I는 '톱니'(gear) — 어느 쪽이 맞는지 결정 필요.
- F1-I 360 폭에서는 틀 · 심볼 · 색 칸이 시안(375)보다 한 줄에 덜 들어가 줄바꿈 위치가 다르다. 이름 · 소개 칸은 시안처럼 지금 값을 placeholder 색으로 그렸다 (입력값 대기).
- F2: 매장을 고르기 전 '아지트로 정하기'는 회색(grey) 버튼으로 그렸다 (시안 '매장 선택 전 비활성'). 고르면 초록. 매장 목록 스크롤 주석은 그리지 않았다.
- F3: 초대 코드 '복사 · 공유 · 새 코드 만들기'는 허브 withIcon 버튼의 안쪽 여백(24)으로는 세 칸에 안 들어가 같은 생김(안쪽 12 · 아이콘 16 calendar)으로 따로 그렸고, 좁으면 글자를 줄인다 — 360 폭에서 '새 코드 만들기'가 작아진다. 아이콘은 시안대로 calendar 자리 (아이콘 대기).
- F3 정원 −/+: 32 원 · gray/200 테두리 · 아이콘 19. A3 정원 버튼(28 · 테두리 없음)과 다르다 — 하나로 맞출지 결정 필요. 저장 버튼은 '변경 전 비활성'이라 회색, 바꾸면 초록(`isSaveEnabled`).
- 초대 링크 주소 'http://10.230.100.107:8088/…'는 시안 값 그대로다 — 실제 공유 주소로 바꿔야 한다.
- 미리보기: B1 · C1 · D1 · E1 커버 설정 아이콘 → F1, F1 행 → 알림 설정(B3-1) · 공지(F5) · F3 · E2 · F1-I · F2 · E1(마스터 넘기기)로 이어진다.

## F1-T · F6 · F1-L · F4 · F4-1 (설정 시트 · 대표 클럽 · 19:946 · 19:977 · 19:1007 · 19:1052 · 19:1060)

- F1-T 마스터 넘기기 시트: 멤버 줄(이름 굵게 · 역할 · 이번 달 라운드)만 있다. 고르면 E3-M 확인창으로 이어 두었다. '총 15명 · 시트 안 스크롤' 주석은 그리지 않았다.
- F6 해산 막힘 배너: gray/100 바탕 · gray/200 테두리 · 경고 아이콘 16(warningThin, 시안에서 받음). 허브 배너(알림 박스) 컴포넌트가 없어 화면 안에서 그렸다. 해산이 가능할 때의 확인 화면 시안이 필요하다.
- F1-L 탈퇴 확인은 E3 확인창과 같은 `MemberConfirmPopup`에 값만 바꿔 쓴다. 확인 버튼이 초록 — E3-K처럼 위험 색 결정 필요.
- F4 대표 클럽: 클럽 엠블럼 자리는 32 회색 원 '엠'(엠블럼 대기). '변경 신청'은 고르기 전 회색, 고르면 초록. 신청 뒤(F4-R)는 아래 묶음에서 `reservedText`로 그린다.
- F4-1(19:1060)은 시안에 '데모 계정에서는 볼 수 없음' 메모만 있어 퍼블하지 않았다.

## 확인 후 화면 (E2-N · F3-S · F1-I-S · F4-R · F4-C · F1-R · E1-1-P · 44:71 · 44:113 · 44:206 · 44:396 · 44:435 · 44:468 · 44:498)

- 모두 기존 뷰의 상태 값으로 그렸다 (새 뷰 없음). 토스트는 허브 `FsToast` — 아래 버튼이 없으면 화면 아래 40, 있으면 그 위.
- E2-N: 신청 3건(재가입대기 추가). '총 3건 (신청 순, 새 신청이 맨 아래)' 파란 주석은 그리지 않았다.
- F3-S: F1 마스터 화면 + '저장했어요' 토스트, 가입 방식 줄 '정원 51명'. 토스트가 '클럽 탈퇴' 줄을 덮는 것은 시안 그대로다.
- F1-I-S: '클럽 정보를 저장했어요' 토스트. 360 폭에서는 내용이 짧아져 토스트가 저장 버튼 바로 위에 뜬다(시안은 버튼과 겹침).
- F4-R: 변경 신청 상자(gray/50 바탕 · gray/200 테두리 · 안쪽 12 · '신청 취소' 글자 버튼)만 보이고 바꿀 클럽 고르기 · 안내 · 아래 버튼은 숨는다. 앞 묶음에서 미리 둔 `reservedBadgeText` · `isSubmitted`는 시안과 달라 `reservedText` · `reservedCancelText`로 바꿨다.
- F4-C · E1-1-P 확인창은 `MemberConfirmPopup` 값만 바꿨다. F4-C는 설명이 없어 `descriptionText`를 선택 값으로 바꿨다. 골든은 다른 확인창처럼 팝업만 찍었다 (뒤 화면 · 딤은 미리보기 PopupStage).
- E1-1-P: 360 폭에서 허브 팝업 버튼(안쪽 24)에 '대표 클럽으로 정하기'가 다 들어가지 않아 말줄임(…)이 생긴다 (시안 375에서는 들어감). 허브 팝업 버튼 안쪽 여백 · 글자 줄이기 규칙 결정 필요. 뒤 화면 '판교 이글스 멤버 목록(축약)'은 자리 표시라 따로 그리지 않았고, 어디서 여는지(다른 클럽 멤버 목록의 어떤 버튼) 시안 확인이 필요하다.
- F1-R: 일반 멤버 보기 + 대표 클럽 줄 '강남 버디클럽 · 12월부터 판교 이글스' · 화살표 → F4-R.
- 미리보기: F1-I 저장 → F1-I-S, F4 변경 신청 → F4-R, F4-R 신청 취소 → F4-C, E1-1-P 확인 → F1-R.

