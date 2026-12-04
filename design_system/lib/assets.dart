import 'package:flutter/services.dart';

/// 에셋 경로 모음 (03 folder-rules 8장).
///
/// 허브 컴포넌트는 `'assets/fs/…'` 경로를 그대로 쓴다.
/// 화면 뷰도 같은 경로 문자열을 쓰고, 패키지 밖(앱 · 미리보기)에서는
/// [FsAssetBundle] 이 `packages/design_system/` 을 붙여 찾는다.
class FsAssets {
  FsAssets._();

  static const _fs = 'assets/fs';

  // appbar
  static const appbarArrowBack = '$_fs/appbar/appbarArrowBack.svg';
  static const appbarClose = '$_fs/appbar/appbarClose.svg';
  static const appbarSetting = '$_fs/appbar/appbarSetting.svg';

  /// 허브 Icons appbar/appbarBookmark (별) — 클럽 앱 하단 탭 '클럽' · 'MY 클럽'
  static const appbarBookmark = '$_fs/appbar/appbarBookmark.svg';

  /// 허브 Icons appbar/appbarShare · appbarList — 클럽 상세 앱바 (시안 107:10702)
  static const appbarShare = '$_fs/appbar/appbarShare.svg';
  static const appbarList = '$_fs/appbar/appbarList.svg';

  // main
  /// 허브 Icons main/alert (color=Solid, 16) — 클럽 앱 헤더 벨
  static const alertSolid = '$_fs/main/alertSolid.svg';

  /// 허브 Icons main/club (color=Color) — 클럽 앱 하단 탭 '랭킹'
  static const clubColor = '$_fs/main/clubColor.svg';

  // nav
  static const pinDefault = '$_fs/nav/pinDefault.svg';

  /// 클럽 앱 하단 탭 왼쪽 뒤로 (시안 iconArea — 허브 이름 없음, 결정 필요)
  static const navArrowBack = '$_fs/nav/navArrowBack.svg';

  // arrow
  static const titleForward = '$_fs/arrow/titleForward.svg';

  /// 허브 Icons arrow/titleBack (16, 색은 SVG 원본 #ADB9C2) — 홀 공략 이전 홀
  static const titleBack = '$_fs/arrow/titleBack.svg';
  static const calendarBack = '$_fs/arrow/calendarBack.svg';
  static const calendarForward = '$_fs/arrow/calendarForward.svg';

  // icons (General)
  static const calendar = '$_fs/icons/calendar.svg';
  static const cashierlessColored = '$_fs/icons/cashierlessColored.svg';
  static const sortBlackMore = '$_fs/icons/sortBlackMore.svg';

  /// 도움말 ⓘ 16 — 허브 Icons help.svg (리포트 '나의 핸디' 옆)
  static const help = '$_fs/icons/help.svg';

  /// 빈 알림 벨 28 — 시안 icon/bell-thin (iconmonstr, 허브 Icons 없음 · 결정 필요)
  static const bellThin = '$_fs/icons/bellThin.svg';

  /// 받는 알림 체크 14 — 시안 icon/check-mark-thin (iconmonstr, 허브 Icons 없음 · 결정 필요)
  static const checkMarkThin = '$_fs/icons/checkMarkThin.svg';
  static const clockThin = '$_fs/icons/clockThin.svg';
  static const refresh = '$_fs/icons/refresh.svg';
  static const userMaleThin = '$_fs/icons/userMaleThin.svg';
  static const shop3 = '$_fs/icons/shop3.svg';

  /// iconmonstr trophy-3 · inbox-thin — 클럽 상세 이달의 멤버 · 대회 빈 상태 (토큰 대기)
  static const trophy3 = '$_fs/icons/trophy3.svg';

  /// 시안 icon/award-12 (14) — 대회 리더보드 · 순위 이름 옆 훈장
  static const award12 = '$_fs/icons/award12.svg';

  /// 시안 icon/pencil-thin (20) — D4-P 날짜 직접 입력
  static const pencilThin = '$_fs/icons/pencilThin.svg';

  /// 시안 icon/download-thin — D3 결과 CSV 내려받기 (운영진+)
  static const downloadThin = '$_fs/icons/downloadThin.svg';

  /// 빈 목록 42 — 시안 empty/list (D2-U 리더보드 빈 상태, 허브 아이콘 대기)
  static const emptyList = '$_fs/icons/emptyList.svg';

  /// 시안 icon/location-pin-thin (24) — B1 고정 공지 핀
  static const locationPinThin = '$_fs/icons/locationPinThin.svg';

  /// 시안 '…' 메뉴 칸 아이콘 (User Icon 12) — F5 공지 메뉴 (자리 표시로 보임)
  static const userSolid12 = '$_fs/icons/userSolid12.svg';
  static const inboxThin = '$_fs/icons/inboxThin.svg';

  /// iconmonstr — F1 클럽 설정 행 아이콘 (시안 19:82, 토큰 대기)
  static const megaphone1 = '$_fs/icons/megaphone1.svg';
  static const signInThin = '$_fs/icons/signInThin.svg';
  static const taskListLined = '$_fs/icons/taskListLined.svg';
  static const trashCanThin = '$_fs/icons/trashCanThin.svg';
  static const logOut8 = '$_fs/icons/logOut8.svg';

  /// 시안 icon/warning-thin (16) — F6 해산 막힘 배너
  static const warningThin = '$_fs/icons/warningThin.svg';

  /// iconmonstr — A3 엠블럼 틀 · 심볼 · 정원 −/+ (시안 28:112, 토큰 대기)
  static const emblemCircle = '$_fs/icons/emblem/circleLined.svg';
  static const emblemShield = '$_fs/icons/emblem/shield1Thin.svg';
  static const emblemStar = '$_fs/icons/emblem/starThin.svg';
  static const emblemHexagon = '$_fs/icons/emblem/hexagonLined.svg';
  static const emblemRhombus = '$_fs/icons/emblem/rhombusLined.svg';
  static const emblemSquare = '$_fs/icons/emblem/squareLined.svg';
  static const emblemPentagon = '$_fs/icons/emblem/pentagonLined.svg';
  static const emblemOctagon = '$_fs/icons/emblem/octagonLined.svg';
  static const emblemFlag = '$_fs/icons/emblem/flagThin.svg';
  static const emblemAward = '$_fs/icons/emblem/award6.svg';
  static const emblemCrown = '$_fs/icons/emblem/crownThin.svg';

  /// F1-I 틀 '톱니' — A3 시안 '리본'(award6) 자리에 들어간다 (시안 19:123)
  static const emblemGear = '$_fs/icons/emblem/gearThin.svg';
  static const emblemGolfBall = '$_fs/icons/emblem/golf1.svg';
  static const emblemGolfClub = '$_fs/icons/emblem/golf2.svg';
  static const plusThin = '$_fs/icons/emblem/plusThin.svg';
  static const minusThin = '$_fs/icons/emblem/minusThin.svg';

  // scorecard
  static const filledDown = '$_fs/scorecard/filledDown.svg';
  static const me = '$_fs/scorecard/me.svg';
  static const scorecardBlackFold = '$_fs/scorecard/scorecardBlackFold.svg';
  static const flaGradeLevelSSm = '$_fs/scorecard/flaGradeLevelSSm.svg';
  static const flaGradeLevelASm = '$_fs/scorecard/flaGradeLevelASm.svg';
  static const flaGradeLevelBSm = '$_fs/scorecard/flaGradeLevelBSm.svg';
  static const flaGradeLevelCSm = '$_fs/scorecard/flaGradeLevelCSm.svg';
  static const flaGradeLevelSMd = '$_fs/scorecard/flaGradeLevelSMd.svg';
  static const flaGradeLevelAMd = '$_fs/scorecard/flaGradeLevelAMd.svg';
  static const flaGradeLevelBMd = '$_fs/scorecard/flaGradeLevelBMd.svg';
  static const flaGradeLevelCMd = '$_fs/scorecard/flaGradeLevelCMd.svg';
  static const gameModeFoursomeSm = '$_fs/scorecard/gameModeFoursomeSm.svg';
  static const gameModeStrokeSm = '$_fs/scorecard/gameModeStrokeSm.svg';
  static const gameModeChampionshipSm =
      '$_fs/scorecard/gameModeChampionshipSm.svg';
  static const gameModeMultiSm = '$_fs/scorecard/gameModeMultiSm.svg';
  static const gameModeChallengeSm = '$_fs/scorecard/gameModeChallengeSm.svg';
  static const gameModeFoursomeLg = '$_fs/scorecard/gameModeFoursomeLg.svg';
  static const gameModeStrokeLg = '$_fs/scorecard/gameModeStrokeLg.svg';
  static const gameModeChampionshipLg =
      '$_fs/scorecard/gameModeChampionshipLg.svg';
  static const gameModeMultiLg = '$_fs/scorecard/gameModeMultiLg.svg';
  static const gameModeChallengeLg = '$_fs/scorecard/gameModeChallengeLg.svg';
  static const gameBadgeAlbatrossSm = '$_fs/scorecard/gameBadgeAlbatrossSm.svg';
  static const gameBadgeHoleinoneSm = '$_fs/scorecard/gameBadgeHoleinoneSm.svg';
  static const gameBadgeEagleSm = '$_fs/scorecard/gameBadgeEagleSm.svg';
  static const gameBadgeCondorSm = '$_fs/scorecard/gameBadgeCondorSm.svg';

  // toggle
  static const mapviewListNor = '$_fs/toggle/mapviewListNor.svg';
  static const mapviewMapNor = '$_fs/toggle/mapviewMapNor.svg';

  // thumbnail — 허브 아이콘에 없어 라이브러리 img/Thumbnail ios_1024 (2221:7823) 에서 받음
  static const imgThumbnail = '$_fs/thumbnail/imgThumbnail.svg';

  // profile — 허브 Icons profile 폴더에는 me · cash 뿐이라 기본 아바타가 없다.
  // 썸네일과 같이 시안 img/Profile (size 72 · type Default, 1714:8126) 에서 받음.
  static const imgProfileDefault = '$_fs/profile/imgProfileDefault.svg';

  // row — 허브 Icons row/rowEventLucky.svg 그대로
  static const rowEventLucky = '$_fs/row/rowEventLucky.svg';

  // images
  static const popupLoading = 'assets/images/popup/loading.svg';

  // images/img — 4차 리포트 사진 (PNG @2x · @3x). 시안에서 받은 원본 그대로.
  static const _img = 'assets/images/img';

  /// 클럽 사진 — 시안 img/Club_Img 의 사진 레이어 (드라이버 1693:47207).
  /// 우드는 시안이 드라이버 사진을 쓴다 (1693:48592).
  static const clubDriver = '$_img/clubDriver.png';

  /// 하이브리드 — 시안 1693:46897 img/Club_Img
  static const clubHybrid = '$_img/clubHybrid.png';

  /// 아이언 · 웨지 — 시안 1693:48746 img/Club_Img
  static const clubIron = '$_img/clubIron.png';

  /// 광고 배너 예시 — 시안 2199:43113 (글자 포함 한 장, 결정 7). 1x 만 받음.
  static const adBanner = '$_img/adBanner.png';

  /// 프로필 사진 예시 — 시안 img/Profile type 3 (1714:8105) 의 사진을 원 영역으로 잘라 받음.
  static const imgProfileSample = '$_img/imgProfileSample.png';

  /// BI 로고 (FRIENDS SCREEN, 흰색 132 × 16) — 허브 Icons 에 없어 시안
  /// 스코어카드 공유 카드 bi/logo (1726:10142) 에서 SVG 로 받음.
  static const biLogo = 'assets/images/logo/biLogo.svg';

  /// 핸디 캐릭터 — 시안 1177:56305 (Impress_nonteeshot6_0043) 원본 PNG 를
  /// 1x 158 · 2x · 3x 로 줄여 받음.
  static const imgHandiCharacter = '$_img/imgHandiCharacter.png';

  // images/illust — 4차 리포트 기록 분석 그림 (시안 SVG, 글자는 코드에서 겹침)
  static const _illust = 'assets/images/illust';

  /// 안착률 분석 코스 그림 339 × 204 — 시안 1654:41186 map + 1654:41217 해저드
  static const fairwayMap = '$_illust/fairwayMap.svg';

  /// 홀컵 적중도 그린 그림 339 × 180 — 시안 1654:41732 (Path 4 × 3 + flag)
  static const greenMap = '$_illust/greenMap.svg';

  /// 반원 그래프 · 발사각 가운데 골프공 24 × 35 — 시안 2389:50788 · 1654:40791
  static const golfBall = '$_illust/golfBall.svg';

  // share — 스코어카드 공유하기 편집형 배경 아이콘 (시안 1738:11278).
  // 허브 Icons 에 없어 시안에서 SVG 로 받음 → 허브 등록 요청 (이름은 임시).

  /// 캐릭터 21.6 × 18.9 — 시안 1738:11282 (아이콘 인스턴스가 아닌 프레임 `_1`)
  static const shareCharacter = '$_fs/share/shareCharacter.svg';

  /// 코스 24 — 시안 1738:11298 `main/30, course`
  static const shareCourse = '$_fs/share/shareCourse.svg';

  /// 카메라 32 — 시안 1738:11395
  static const shareCamera = '$_fs/share/shareCamera.svg';

  /// 앨범 24 — 시안 1738:11437
  static const shareAlbum = '$_fs/share/shareAlbum.svg';

  // images/img — 편집형 레이아웃 썸네일 90 (1x 90 · 2x · 3x).
  // 시안 1738:12558 img_layout 의 A–F 사진 채우기 원본(1440)을 줄여 받음.
  static const shareLayoutA = '$_img/shareLayoutA.png';
  static const shareLayoutB = '$_img/shareLayoutB.png';
  static const shareLayoutC = '$_img/shareLayoutC.png';
  static const shareLayoutD = '$_img/shareLayoutD.png';
  static const shareLayoutE = '$_img/shareLayoutE.png';
  static const shareLayoutF = '$_img/shareLayoutF.png';

  // images/bg — 편집형 카드 배경 (1x 360 · 2x · 3x). 시안 2244:46982 이미지
  // 채우기 원본(1500)을 줄여 받음. 코스 배경은 시안 없음.
  static const shareBgCharacter = 'assets/images/bg/shareBgCharacter.png';
}

/// 패키지 에셋 어댑터 — 개발 추가.
///
/// 허브 컴포넌트 코드는 앱 안에 있다고 가정해 `'assets/…'` 로 에셋을 찾는다.
/// design_system 을 패키지로 쓰면 실제 키는 `packages/design_system/assets/…` 라서,
/// 허브 코드를 고치지 않고 이 번들이 키를 바꿔 찾는다.
/// 앱 · 미리보기의 루트를 `DefaultAssetBundle(bundle: FsAssetBundle(), …)` 로 감싼다.
class FsAssetBundle extends CachingAssetBundle {
  FsAssetBundle({AssetBundle? parent}) : _parent = parent ?? rootBundle;

  final AssetBundle _parent;

  static const _prefix = 'packages/design_system/';

  String _map(String key) =>
      key.startsWith('assets/fs/') ||
          key.startsWith('assets/images/popup/') ||
          key.startsWith('assets/images/img/') ||
          key.startsWith('assets/images/logo/') ||
          key.startsWith('assets/images/illust/') ||
          key.startsWith('assets/images/bg/') ||
          // 허브 FsContainer 새로고침 아이콘 (refresh_24.svg)
          key.startsWith('assets/icons/container/')
      ? '$_prefix$key'
      : key;

  @override
  Future<ByteData> load(String key) => _parent.load(_map(key));

  @override
  Future<ImmutableBuffer> loadBuffer(String key) =>
      _parent.loadBuffer(_map(key));
}
