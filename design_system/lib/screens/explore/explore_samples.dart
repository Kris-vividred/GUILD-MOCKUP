import 'club_map_view.dart';
import 'contents/explore_parts.dart';
import 'explore_list_view.dart';
import 'explore_sheets.dart';

/// 탐색 메뉴 샘플 — 시안 문구 그대로 (골든 · 미리보기용).
class ExploreSamples {
  ExploreSamples._();

  static const _segments = ['목록', '지도'];

  static const _gangnam = ClubCardData(
    clubName: '강남 버디클럽',
    nameBadgeText: '내 클럽',
    isMyClub: true,
    introText: '강남 아지트에서 매주 모이는 주중·주말 라운드 클럽',
    infoText: '경남 · 멤버 16/50 · 이번 달 전국 1위',
    agitText: '아지트 가야스크린골프',
    joinTypeText: '바로 가입',
  );

  static const _dawn = ClubCardData(
    clubName: '새벽 티샷',
    introText: '출근 전 새벽 라운드. 초대 코드로만 가입',
    infoText: '서울 · 멤버 6/20 · 이번 달 전국 6위',
    agitText: '아지트 없음',
    joinTypeText: '초대 코드',
  );

  /// 25:8 A1 클럽 탐색
  static const list = ExploreListViewData(
    titleText: '탐색',
    segmentTextList: _segments,
    searchPlaceholderText: '클럽 이름으로 찾기',
    createClubText: '+ 클럽 만들기',
    inviteCodeText: '초대 코드 입력',
    membershipText: '지금 1개 클럽에 소속돼 있어요. 9개 더 가입할 수 있어요.',
    storeTitleText: '가야스크린골프 기준',
    storeSubText: '최근 30일 가장 자주 간 매장이에요',
    changeStoreText: '바꾸기',
    regionFilterText: '시·도 전체',
    sortChipList: ['활동 점수 순', '최근 활동 순'],
    storeSectionTitleText: '이 매장의 아지트 클럽 1개',
    storeClubList: [_gangnam],
    popularSectionTitleText: '활동이 많은 클럽',
    popularClubList: [
      ClubCardData(
        clubName: '부산 이글당',
        emblemCaptionText: '2025년 1위',
        introText: '부산 최대 스크린골프 클럽',
        infoText: '인천 · 멤버 30/30 · 이번 달 전국 2위',
        agitText: '아지트 과금시작일2',
        joinTypeText: '바로 가입',
      ),
      ClubCardData(
        clubName: '판교 테크노 골프',
        nameBadgeText: '추가 가입',
        introText: '경기 판교 테크노 골프 — 아지트에서 함께 쳐요',
        infoText: '경기 · 멤버 20/40 · 이번 달 전국 3위 · 경기 남부 1위',
        agitText: '아지트 기술지원',
        joinTypeText: '승인 후 가입',
      ),
      _dawn,
    ],
    tabTextList: ['클럽', '랭킹', '발견', 'MY 클럽'],
  );

  /// 25:128 A1-S 기준 매장 바꾸기 시트
  static const storeSelect = StoreSelectSheetData(
    titleText: '기준 매장 바꾸기',
    searchPlaceholderText: '매장 이름이나 지역으로 찾기',
    thumbnailText: '매장',
    storeList: [
      StoreRowData(storeName: '가야스크린골프', regionText: '경남'),
      StoreRowData(storeName: '고정할부 매장C', regionText: '경기'),
      StoreRowData(storeName: '기술지원', regionText: '경기'),
      StoreRowData(storeName: '논현', regionText: '서울'),
    ],
  );

  /// 25:200 A1-1 클럽 지도 (지역 줌)
  static const mapRegion = ClubMapViewData(
    titleText: '클럽',
    segmentTextList: _segments,
    topChipList: ['경남 >', '전국'],
    mapPlaceholderText: '지도',
    // 시안 좌표 (227, 260) · (92, 420) ÷ 지도 375 × 760
    storeMarkerList: [
      StoreMarkerData(x: 0.605, y: 0.342, isSelected: true),
      StoreMarkerData(x: 0.245, y: 0.553),
    ],
    myStoreText: '내 매장 위치로',
    copyrightText: '저작권 표기',
  );

  /// 25:246 A1-1 클럽 지도 (전국 줌)
  static const mapNation = ClubMapViewData(
    titleText: '클럽',
    segmentTextList: _segments,
    topChipList: ['전국', '아지트 없는 클럽 1개 보기 >'],
    mapPlaceholderText: '지도',
    // 시안 좌표 ÷ 지도 375 × 760
    regionMarkerList: [
      RegionMarkerData(countText: '14', regionText: '서울', x: 0.32, y: 0.171),
      RegionMarkerData(countText: '2', regionText: '인천', x: 0.133, y: 0.211),
      RegionMarkerData(countText: '8', regionText: '경기', x: 0.453, y: 0.257),
      RegionMarkerData(countText: '1', regionText: '강원', x: 0.693, y: 0.158),
      RegionMarkerData(countText: '1', regionText: '대전', x: 0.4, y: 0.408),
      RegionMarkerData(countText: '1', regionText: '경북', x: 0.72, y: 0.382),
      RegionMarkerData(countText: '1', regionText: '광주', x: 0.24, y: 0.592),
      RegionMarkerData(countText: '1', regionText: '경남', x: 0.56, y: 0.579),
      RegionMarkerData(countText: '1', regionText: '울산', x: 0.8, y: 0.526),
      RegionMarkerData(countText: '1', regionText: '부산', x: 0.747, y: 0.632),
    ],
    hintText: '시·도를 누르면 매장별 클럽이 보여요',
    myStoreText: '내 매장 위치로',
    copyrightText: '저작권 표기',
  );

  /// 25:326 A1-1a 매장 클럽 시트
  static const storeClub = StoreClubSheetData(
    storeName: '가야스크린골프',
    addressText: '경남 김해시 · 경남 지역',
    sectionTitleText: '이 매장을 아지트로 둔 클럽 1개',
    clubList: [
      StoreClubRowData(
        clubName: '강남 버디클럽',
        nameBadgeText: '내 클럽',
        isMyClub: true,
        infoText: '멤버 16/50 · 이번 달 전국 1위',
        joinTypeText: '바로 가입',
      ),
    ],
  );

  /// 25:394 A1-1b 지역 정보 시트
  static const regionInfo = RegionInfoSheetData(
    titleText: '경남 지역 1곳',
    descriptionText: '지역 순위는 이 지역 단위로 매겨요. 클럽이 5개가 되면 지역 1위가 생겨요.',
    regionList: [RegionRowData(regionText: '경남', statusText: '준비 중 · 클럽 1개')],
  );

  /// 27:8 A1-1c 아지트 없는 클럽 시트
  static const noAgitClub = NoAgitClubSheetData(
    titleText: '전국 아지트 없는 클럽 1개',
    descriptionText: '아지트 매장을 정하지 않아 지도에는 안 보이는 클럽이에요',
    clubList: [_dawn],
  );
}
