import 'common_home_view.dart';
import 'contents/common_home_cards.dart';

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
    updateList: [
      '삼성동 굿샷회가 6계단 올라 7위가 됐어요',
      '구로 퇴근길 버디가 처음 10위 안에 들었어요 (10위)',
      '강남 버디클럽이 2개월째 1위를 지키고 있어요',
    ],
    nearbyTitleText: '주변 아지트 대회',
    nearbyRegionText: '경남',
    competitionList: [
      CompetitionCardData(
        nameText: '11월 월례회',
        hostText: '강남 버디클럽 · 가야스크린골프',
        statusText: '진행 중',
        dDayText: 'D-18',
        myClubBadgeText: '내 클럽',
      ),
    ],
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
}
