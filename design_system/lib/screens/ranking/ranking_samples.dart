import '../common/common_home_view.dart';
import 'contents/ranking_parts.dart';
import 'ranking_view.dart';
import 'region_top_view.dart';
import 'score_criteria_popup.dart';

/// 랭킹 메뉴 샘플 — 시안 문구 그대로 (골든 · 미리보기용).
class RankingSamples {
  RankingSamples._();

  static const _tabs = ['전국', '내 지역', '지역 1위'];

  static const _gangnamTop = RankRowData(
    rankText: '1',
    changeText: '–',
    clubName: '강남 버디클럽',
    subText: '전국 1위 · 참여율 100% (16/16)',
    scoreText: '141.5점',
    isTopRank: true,
    isHighlighted: true,
  );

  /// 19:1073 전국 월간
  static const nationalMonthly = RankingViewData(
    titleText: '랭킹',
    tabTextList: _tabs,
    periodChipList: ['월간', '연간'],
    monthChipList: ['이번 달', '지난달'],
    infoText: '11월 · 전국 30개 클럽 · 11월 12일 15:40 기준',
    criteriaText: '점수 기준',
    podiumList: [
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
      PodiumData(
        rankText: '3',
        clubName: '판교 테크노 골프',
        scoreText: '77점',
        badgeTextList: ['이번 달 3위'],
      ),
    ],
    podiumIndex: 2,
    podiumCount: 3,
    myClubSummary: MyClubSummaryData(
      titleText: '우리 클럽 순위',
      subText: '전국 1위',
      leadText: '2위 부산 이글당과 41.5점 차로 앞서 있어요',
      contributionText: '우리 클럽 141.5점 중 내가 12점(9%)을 모았어요',
      rowList: [
        _gangnamTop,
        RankRowData(
          rankText: '2',
          changeText: '–',
          clubName: '부산 이글당',
          subText: '참여율 50% (15/30)',
          scoreText: '100점',
          isTopRank: true,
        ),
        RankRowData(
          rankText: '3',
          changeText: '–',
          clubName: '판교 테크노 골프',
          subText: '참여율 55% (11/20)',
          scoreText: '77점',
          isTopRank: true,
        ),
        RankRowData(
          rankText: '4',
          changeText: '–',
          clubName: '봉은사로 퇴근골프',
          subText: '참여율 67% (10/15)',
          scoreText: '70점',
        ),
      ],
    ),
    updateTitleText: '이번 갱신에서는',
    updateList: [
      '삼성동 굿샷회가 6계단 올라 7위가 됐어요',
      '구로 퇴근길 버디가 처음 10위 안에 들었어요 (10위)',
      '강남 버디클럽이 2개월째 1위를 지키고 있어요',
    ],
    rankTitleText: '전체 순위',
    rankList: [
      RankRowData(
        rankText: '1',
        changeText: '–',
        clubName: '강남 버디클럽',
        subText: '참여율 100% (16/16)',
        scoreText: '141.5점',
        isTopRank: true,
        isHighlighted: true,
      ),
      RankRowData(
        rankText: '2',
        changeText: '–',
        clubName: '부산 이글당',
        subText: '참여율 50% (15/30)',
        scoreText: '100점',
        emblemCaptionText: '2025년 1위',
        isTopRank: true,
      ),
      RankRowData(
        rankText: '5',
        changeText: '–',
        clubName: '분당 이매 골프회',
        subText: '참여율 64% (9/14)',
        scoreText: '54점',
      ),
      RankRowData(
        rankText: '7',
        changeText: '↑6',
        clubName: '삼성동 굿샷회',
        subText: '참여율 67% (8/12)',
        scoreText: '48점',
      ),
      RankRowData(
        rankText: '27',
        changeText: '↑3',
        clubName: '신도림 스윙메이트',
        subText: '참여율 50% (3/6)',
        scoreText: '12점',
      ),
    ],
    noteText:
        '지역 순위는 아지트 매장이 있는 지역(가까운 시·군·구를 묶은 단위) 기준이에요. '
        '전국 1~3위만 엠블럼 장식, 지역 1위는 “11월 경남 1위” 배지를 받아요. '
        '휴면 클럽은 순위에서 빠져요.',
    myClubBarTitleText: '우리 클럽',
    myClubBarRow: _gangnamTop,
  );

  /// 19:1267 전국 연간
  static const nationalYearly = RankingViewData(
    titleText: '랭킹',
    tabTextList: _tabs,
    periodChipList: ['월간', '연간'],
    selectedPeriodIndex: 1,
    monthChipList: ['2026년'],
    infoText: '2026 시즌 · 1~10월 확정 · 클럽 30개',
    criteriaText: '점수 기준',
    projection: ProjectionToggleData(
      descriptionText: '확정된 달까지의 포인트예요.',
      titleText: '이번 달 예상 포인트 포함하기',
    ),
    rankList: [
      RankRowData(
        rankText: '1',
        changeText: '–',
        clubName: '판교 테크노 골프',
        subText: '월간 1위 3회',
        scoreText: '980P',
        isTopRank: true,
      ),
      RankRowData(
        rankText: '2',
        changeText: '–',
        clubName: '봉은사로 퇴근골프',
        subText: '월간 1위 3회',
        scoreText: '930P',
        isTopRank: true,
      ),
      RankRowData(
        rankText: '3',
        changeText: '–',
        clubName: '부산 이글당',
        subText: '월간 1위 1회',
        scoreText: '635P',
        isTopRank: true,
      ),
      _gangnamYearly,
    ],
    myClubBarTitleText: '우리 클럽',
    myClubBarRow: _gangnamYearly,
  );

  static const _gangnamYearly = RankRowData(
    rankText: '4',
    changeText: '–',
    clubName: '강남 버디클럽',
    subText: '월간 1위 3회',
    scoreText: '535P',
    isHighlighted: true,
  );

  /// 19:1366 내 지역 준비 중 (ViewState.empty)
  static const regionPreparing = RankingViewData(
    titleText: '랭킹',
    tabTextList: _tabs,
    selectedTabIndex: 1,
    monthChipList: ['이번 달', '지난달'],
    infoText: '11월 · 경남 · 11월 12일 15:40 기준',
    criteriaText: '점수 기준',
    myClubBarTitleText: '우리 클럽',
    emptyTitleText: '아직 준비 중',
    emptyDescriptionText: '경남에 아지트 클럽이 5개가 안 돼서\n아직 지역 순위를 매기지 않아요.',
  );

  /// 19:1409 내 지역 순위 (클럽 미가입)
  static const regionRanking = RankingViewData(
    titleText: '랭킹',
    tabTextList: _tabs,
    selectedTabIndex: 1,
    monthChipList: ['이번 달', '지난달'],
    infoText: '11월 · 경기 남부 클럽 6개 · 11월 12일 15:56 기준',
    criteriaText: '점수 기준',
    rankList: [
      RankRowData(
        rankText: '1',
        changeText: '–',
        clubName: '판교 테크노 골프',
        subText: '전국 3위 · 참여율 55% (11/20)',
        scoreText: '77점',
        isTopRank: true,
      ),
      RankRowData(
        rankText: '2',
        changeText: '–',
        clubName: '분당 이매 골프회',
        subText: '전국 5위 · 참여율 64% (9/14)',
        scoreText: '54점',
        isTopRank: true,
      ),
      RankRowData(
        rankText: '3',
        changeText: '↓2',
        clubName: '판교 이글스',
        subText: '전국 12위 · 참여율 70% (7/10)',
        scoreText: '32점',
        isTopRank: true,
      ),
      RankRowData(
        rankText: '4',
        changeText: '↑2',
        clubName: '용인 처인 골프클럽',
        subText: '전국 16위 · 참여율 56% (5/9)',
        scoreText: '25점',
      ),
    ],
    noteText:
        '지역 순위는 아지트 매장이 있는 지역(가까운 시·군·구를 묶은 단위) 기준이에요. '
        '전국 1~3위만 엠블럼 장식, 지역 1위는 “11월 경기 남부 1위” 배지를 받아요. '
        '휴면 클럽은 순위에서 빠져요.',
    myClubBarTitleText: '우리 클럽',
    joinPromptText: '클럽에 가입하면 여기에 우리 클럽이 보여요',
    exploreText: '클럽 둘러보기',
  );

  /// 19:1494 C3-1 지역 1위 모음
  static const regionTop = RegionTopViewData(
    titleText: '랭킹',
    tabTextList: _tabs,
    periodChipList: ['이번 달', '지난달', '올해'],
    infoTitleText: '11월 활동 점수 기준 · 11월 12일 15:40 기준',
    infoSubText: '이번 달은 지금 1위예요. 점수가 갱신되면 바뀔 수 있어요.',
    regionTileList: [
      RegionTileData(nameText: '경기 북부', row: 0, col: 1),
      RegionTileData(nameText: '강원', row: 0, col: 3),
      RegionTileData(nameText: '인천', row: 1, col: 0),
      RegionTileData(nameText: '서울 서북', row: 1, col: 1),
      RegionTileData(nameText: '서울 도심', row: 1, col: 2),
      RegionTileData(nameText: '서울 동북', row: 1, col: 3),
      RegionTileData(nameText: '경기 동부', row: 1, col: 4),
      RegionTileData(nameText: '경기 서부', row: 2, col: 0),
      RegionTileData(
        nameText: '서울 서남',
        row: 2,
        col: 1,
        state: RegionTileState.leader,
        monthsText: '2개월째',
      ),
      RegionTileData(
        nameText: '서울 동남',
        row: 2,
        col: 2,
        state: RegionTileState.leader,
        monthsText: '3개월째',
      ),
      RegionTileData(
        nameText: '경기 남부',
        row: 2,
        col: 3,
        state: RegionTileState.leader,
        monthsText: '1개월째',
      ),
      RegionTileData(nameText: '충남', row: 3, col: 0),
      RegionTileData(nameText: '세종', row: 3, col: 1),
      RegionTileData(nameText: '대전', row: 3, col: 2),
      RegionTileData(nameText: '충북', row: 3, col: 3),
      RegionTileData(nameText: '경북', row: 3, col: 4),
      RegionTileData(nameText: '전북', row: 4, col: 0),
      RegionTileData(nameText: '대구', row: 4, col: 3),
      RegionTileData(nameText: '울산', row: 4, col: 4),
      RegionTileData(nameText: '광주', row: 5, col: 0),
      RegionTileData(nameText: '전남', row: 5, col: 1),
      RegionTileData(
        nameText: '경남',
        row: 5,
        col: 3,
        state: RegionTileState.mine,
      ),
      RegionTileData(nameText: '부산', row: 5, col: 4),
      RegionTileData(nameText: '제주', row: 6, col: 0),
    ],
    tileNoteText:
        '타일 색은 지역 1위 클럽의 엠블럼 색이에요. 회색 점선은 클럽이 5개가 안 돼 아직 준비 중인 지역이에요.',
    myRegionCard: MyRegionCardData(
      regionText: '경남',
      badgeTextList: ['준비 중', '내 지역'],
      descriptionText: '클럽 1개 · 5개가 되면 지역 1위가 생겨요',
      valueText: '–',
    ),
    topList: [
      RegionTopClubData(
        clubName: '판교 테크노 골프',
        regionText: '경기 남부',
        subText: '1개월째 1위 · 2위 분당 이매 골프회가 23점 차로 추격 중',
        scoreText: '77점',
      ),
      RegionTopClubData(
        clubName: '봉은사로 퇴근골프',
        regionText: '서울 동남',
        subText: '3개월째 1위 · 2위 삼성동 굿샷회가 22점 차로 추격 중',
        scoreText: '70점',
      ),
      RegionTopClubData(
        clubName: '구로 퇴근길 버디',
        regionText: '서울 서남',
        subText: '2개월째 1위 · 2위 사당역 주말골프가 11점 차로 추격 중',
        scoreText: '36점',
      ),
    ],
    pendingTitleText: '준비 중 20곳',
    pendingDescriptionText: '클럽 5개가 되면 지역 1위가 생겨요',
    expandText: '펼치기 ∨',
  );

  /// 19:1644 H2-D 점수 기준
  static const scoreCriteria = ScoreCriteriaPopupData(
    titleText: '점수 기준',
    bodyText:
        '매달 1일 0점에서 다시 시작해요.\n'
        '· 멤버가 라운드를 완주하면 1점 (9홀은 0.5점)\n'
        '· 클럽 대회를 개설하면 10점 (완주 3명 이상)\n'
        '· 클럽 대회에 참가해 완주한 멤버 한 명마다 2점\n'
        '· 이번 달 활동한 멤버 한 명마다 3점 (대표 클럽), 다른 클럽 대회만 친 멤버는 1점\n'
        '클럽 크기로 보정하지 않고, 대신 참여율(활동한 멤버 ÷ 전체 멤버)을 같이 보여 줘요.',
    confirmText: '확인',
  );
}
