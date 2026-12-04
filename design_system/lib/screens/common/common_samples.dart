import 'common_home_view.dart';
import 'contents/common_home_cards.dart';
import 'my_club_empty_view.dart';
import 'notification_list_view.dart';
import 'notification_setting_view.dart';

/// 공통 · 홈 시안 예시 값 — Wireframe 18:2035 · 18:2131 · 41:729 그대로.
class CommonSamples {
  CommonSamples._();

  static const _podiumList = [
    PodiumData(
      rankText: '1',
      clubName: '강남 버디클럽',
      scoreText: '141.5점',
      badgeTextList: ['2개월째 1위'],
      isFirst: true,
    ),
    PodiumData(
      rankText: '2',
      clubName: '부산 이글당',
      scoreText: '100점',
      badgeTextList: ['2025년 1위', '이번 달 2위'],
    ),
    PodiumData(
      rankText: '3',
      clubName: '판교 테크노 골프',
      scoreText: '77점',
      badgeTextList: ['이번 달 3위'],
    ),
  ];

  static const _updateList = [
    '삼성동 굿샷회가 6계단 올라 7위가 됐어요',
    '구로 퇴근길 버디가 처음 10위 안에 들었어요 (10위)',
    '강남 버디클럽이 2개월째 1위를 지키고 있어요',
  ];

  static const _competitionList = [
    CompetitionCardData(
      nameText: '11월 월례회',
      hostText: '강남 버디클럽 · 가야스크린골프',
      statusText: '진행 중',
      dDayText: 'D-18',
      myClubBadgeText: '내 클럽',
    ),
  ];

  static const home = CommonHomeViewData(
    titleText: '클럽',
    primaryClub: PrimaryClubData(
      clubName: '강남 버디클럽',
      primaryBadgeText: '대표',
      summaryText: '11월 전국 1위 · 진행 중 대회 2개',
      noticeText: '새 공지 없음',
    ),
    startTitleText: '클럽 시작하기',
    startDescriptionText: '자주 가는 마음골프 투에서 모이는 클럽이에요',
    startClubText: '+ 클럽 만들기',
    inviteCodeText: '초대 코드 입력',
    rankingTitleText: '11월 전국 랭킹',
    baseTimeText: '11월 12일 15:40 기준',
    viewAllText: '전체 보기',
    podiumList: _podiumList,
    podiumIndex: 0,
    podiumCount: 3,
    regionTitleText: '경남 지역 1위',
    regionBasisText: '대표 클럽 아지트 기준',
    regionDescriptionText: '경남 지역 순위는 클럽이 5개가 되면 생겨요 (지금 1개)',
    updateTitleText: '이번 갱신에서는',
    updateList: _updateList,
    nearbyTitleText: '주변 아지트 대회',
    nearbyRegionText: '경남',
    competitionList: _competitionList,
    tabTextList: ['클럽', '랭킹', '발견', 'MY 클럽'],
  );

  /// H1-N_공통 홈 (새 공지) (41:729) — 공지 줄 · 알림 배지만 다르다
  static const newNotice = CommonHomeViewData(
    titleText: '클럽',
    primaryClub: PrimaryClubData(
      clubName: '강남 버디클럽',
      primaryBadgeText: '대표',
      summaryText: '11월 전국 1위 · 진행 중 대회 2개',
      noticeText: '새 공지 · 테스트 공지(지울 예정)',
      hasNewNotice: true,
    ),
    alarmBadgeText: '3',
    startTitleText: '클럽 시작하기',
    startDescriptionText: '자주 가는 마음골프 투에서 모이는 클럽이에요',
    startClubText: '+ 클럽 만들기',
    inviteCodeText: '초대 코드 입력',
    rankingTitleText: '11월 전국 랭킹',
    baseTimeText: '11월 12일 15:40 기준',
    viewAllText: '전체 보기',
    podiumList: _podiumList,
    podiumIndex: 0,
    podiumCount: 3,
    regionTitleText: '경남 지역 1위',
    regionBasisText: '대표 클럽 아지트 기준',
    regionDescriptionText: '경남 지역 순위는 클럽이 5개가 되면 생겨요 (지금 1개)',
    updateTitleText: '이번 갱신에서는',
    updateList: _updateList,
    nearbyTitleText: '주변 아지트 대회',
    nearbyRegionText: '경남',
    competitionList: _competitionList,
    tabTextList: ['클럽', '랭킹', '발견', 'MY 클럽'],
  );

  /// H1_공통 홈 (소속 없음)
  static const noClub = CommonHomeViewData(
    titleText: '클럽',
    primaryClub: null,
    startTitleText: '클럽 시작하기',
    startDescriptionText: '자주 가는 마음골프 투에서 모이는 클럽이에요',
    startClubText: '+ 클럽 만들기',
    inviteCodeText: '초대 코드 입력',
    recommendClub: RecommendClubData(
      clubName: '판교 이글스',
      subText: '멤버 10/30 · 전국 12위',
      rankText: '2025년 2위',
      badgeText: '승인 후 가입',
    ),
    rankingTitleText: '11월 전국 랭킹',
    baseTimeText: '11월 12일 15:40 기준',
    viewAllText: '전체 보기',
    podiumList: _podiumList,
    podiumIndex: 0,
    podiumCount: 3,
    regionTitleText: '경남 지역 1위',
    regionBasisText: '대표 클럽 아지트 기준',
    regionDescriptionText: '경남 지역 순위는 클럽이 5개가 되면 생겨요 (지금 1개)',
    updateTitleText: '이번 갱신에서는',
    updateList: [
      '삼성동 굿샷회가 6계단 올라 7위가 됐어요',
      '구로 퇴근길 버디가 처음 10위 안에 들었어요 (10위)',
      '강남 버디클럽이 2개월째 1위를 지키고 있어요',
    ],
    nearbyTitleText: '주변 아지트 대회',
    nearbyRegionText: '경남',
    competitionList: [],
    tabTextList: ['클럽', '랭킹', '발견', 'MY 클럽'],
  );

  /// B3_알림 목록 (18:2262 · 빈 상태 18:2241)
  static const notificationList = NotificationListViewData(
    titleText: '알림',
    readAllText: '모두 읽음',
    filterList: ['전체', '강남 버디클럽', '판교 이글스'],
    sectionList: [
      NotificationSectionData(
        headerText: '이번 주',
        notificationList: [
          NotificationData(
            clubName: '강남 버디클럽',
            titleText: '대회 결과가 확정됐어요',
            subText: '11월 주중 번개',
            timeText: '어제',
            isUnread: true,
          ),
          NotificationData(
            clubName: '강남 버디클럽',
            titleText: '주간 랭킹이 확정됐어요',
            subText: '11월 1주차 강남 버디클럽 주간 랭킹을 확인해 보세요.',
            timeText: '월요일',
            isUnread: true,
          ),
          NotificationData(
            clubName: '강남 버디클럽',
            titleText: '강남 버디클럽 새 공지',
            subText: '11월 월례회 안내',
            timeText: '금요일',
          ),
        ],
      ),
      NotificationSectionData(
        headerText: '지난 알림',
        notificationList: [
          NotificationData(
            clubName: '강남 버디클럽',
            titleText: '새 대회가 개설됐어요',
            subText: '가을 정기전',
            timeText: '10/31',
          ),
        ],
      ),
    ],
    emptyText: '아직 알림이 없어요',
  );

  /// 빈 상태 시안은 칩이 '전체 · 강남 버디클럽' 둘
  static const notificationListEmpty = NotificationListViewData(
    titleText: '알림',
    readAllText: '모두 읽음',
    filterList: ['전체', '강남 버디클럽'],
    sectionList: [],
    emptyText: '아직 알림이 없어요',
  );

  /// B3-1_알림 설정 (18:2311)
  static const notificationSetting = NotificationSettingViewData(
    titleText: '알림 설정',
    switchTitleText: '클럽 알림 받기',
    switchDescriptionText: '모든 클럽 소식을 알림 목록으로 받아요',
    isAlarmOn: true,
    receiveTitleText: '받는 알림',
    receiveList: [
      '가입 신청이 왔을 때 (운영진 이상)',
      '내 가입 신청이 승인·거절됐을 때',
      '새 공지',
      '대회가 개설됐을 때 · 마감이 다가올 때 · 결과가 확정됐을 때',
      '주간·월간 랭킹 확정 · 전국 순위가 바뀌었을 때',
      '마스터 변경·해산·강퇴',
    ],
    noteText: '지금은 모든 알림을 한 번에만 켜고 끌 수 있어요.',
  );

  /// B4_내 클럽 빈 상태 (18:2352)
  static const myClubEmpty = MyClubEmptyViewData(
    titleText: '내 클럽',
    emptyTitleText: '아직 소속 클럽이 없어요',
    emptyDescriptionText: '클럽에 가입하면 공지·대회·클럽 내 순위를 여기서 볼 수 있어요.',
    exploreText: '클럽 둘러보기',
    tabTextList: ['클럽', '랭킹', '발견', 'MY 클럽'],
  );

  /// B4-W_내 클럽 빈 상태 (가입 신청 대기) (41:694)
  static const myClubWaiting = MyClubEmptyViewData(
    titleText: '내 클럽',
    emptyTitleText: '아직 소속 클럽이 없어요',
    emptyDescriptionText: '클럽에 가입하면 공지·대회·클럽 내 순위를 여기서 볼 수 있어요.',
    waitingText: '판교 이글스 · 승인 대기 중',
    exploreText: '클럽 둘러보기',
    tabTextList: ['클럽', '랭킹', '발견', 'MY 클럽'],
  );
}
