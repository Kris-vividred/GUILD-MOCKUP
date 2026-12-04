import '../explore/contents/club_detail_parts.dart' show InfoRowData;
import 'competition_detail_view.dart';
import 'competition_list_view.dart';
import 'competition_result_view.dart';

/// 대회 메뉴 샘플 — 시안 문구 그대로 (골든 · 미리보기용).
class CompetitionSamples {
  CompetitionSamples._();

  static const _tabs = ['홈', '랭킹', '대회', '멤버'];
  static const _filters = ['진행 중', '진행 예정', '종료'];
  static const _guide = '대회는 Tup2·Q 대회 목록에서 [강남 버디클럽]을 찾아 입장해 주세요.';

  /// 19:749 D1 대회 목록 — 진행 중 (운영진)
  static const listOngoing = CompetitionListViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: _tabs,
    isStaff: true,
    quotaText: '이번 달 일반 대회 2/4회',
    quotaSubText: '아지트 대회 1/4회 · 별도 집계',
    openText: '+ 대회 개설',
    filterTextList: _filters,
    selectedFilterIndex: 0,
    competitionList: [
      CompetitionListItemData(
        typeBadgeText: '스트로크',
        placeBadgeText: '모든 매장',
        titleText: '가을 정기전',
        holeText: '18홀',
        statusText: '진행 중',
        isOngoing: true,
        dDayText: 'D-18',
        periodText: '11/1~11/30',
        resultText: '참가 10명 · 9위',
      ),
      CompetitionListItemData(
        typeBadgeText: '스트로크',
        placeBadgeText: '아지트',
        titleText: '11월 월례회',
        holeText: '18홀',
        statusText: '진행 중',
        isOngoing: true,
        dDayText: 'D-18',
        periodText: '11/1~11/30',
        resultText: '참가 15명 · 9위',
      ),
    ],
    guideText: _guide,
  );

  /// 19:856 D1 대회 목록 — 종료 필터
  static const listEnded = CompetitionListViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: _tabs,
    isStaff: true,
    quotaText: '이번 달 일반 대회 2/4회',
    quotaSubText: '아지트 대회 1/4회 · 별도 집계',
    openText: '+ 대회 개설',
    filterTextList: _filters,
    selectedFilterIndex: 2,
    competitionList: [
      CompetitionListItemData(
        typeBadgeText: '스트로크',
        placeBadgeText: '모든 매장',
        titleText: '11월 주중 번개',
        holeText: '18홀',
        statusText: '종료',
        periodText: '11/9~11/10',
        resultText: '완주 6명 · 6위',
      ),
      CompetitionListItemData(
        typeBadgeText: '스트로크',
        placeBadgeText: '모든 매장',
        titleText: '10월 번개',
        holeText: '18홀',
        statusText: '종료',
        periodText: '10/20~10/21',
        resultText: '완주 2명',
      ),
      CompetitionListItemData(
        typeBadgeText: '스트로크',
        placeBadgeText: '아지트',
        titleText: '10월 월례회',
        holeText: '18홀',
        statusText: '종료',
        periodText: '10/1~10/31',
        resultText: '완주 8명 · 7위',
      ),
    ],
    guideText: _guide,
  );

  static const _myRank = LeaderboardRowData(
    rankText: '9',
    name: '김마스터 (나)',
    playCountText: '2회',
    scoreText: '81타',
    isMine: true,
  );

  /// 19:408 D2 대회 상세 — 진행 중 · 실시간 리더보드
  static const detail = CompetitionDetailViewData(
    titleText: '11월 월례회',
    badgeTextList: ['진행 중 · D-18', '스트로크', '아지트'],
    infoRowList: [
      InfoRowData(labelText: '기간', valueText: '11/1(일) ~ 11/30(월)'),
      InfoRowData(labelText: '코스', valueText: '레이크 코스 · 18홀'),
      InfoRowData(labelText: '참가 횟수', valueText: '1인 3회 · 베스트 1개만 반영'),
      InfoRowData(labelText: '매장', valueText: '가야스크린골프에서 친 라운드만'),
      InfoRowData(labelText: '환경', valueText: '바람 보통 · 그린 보통 · 멀리건 없음'),
      InfoRowData(labelText: '시상', valueText: '메달리스트 · 롱기스트 · 니어리스트'),
      InfoRowData(labelText: '개설자', valueText: '김마스터'),
    ],
    leaderboardTitleText: '리더보드',
    leaderboardSubText: '실시간',
    leaderboardList: [
      LeaderboardRowData(
        rankText: '1',
        name: '운영진박',
        playCountText: '3회',
        scoreText: '65타',
      ),
      LeaderboardRowData(
        rankText: '2',
        name: '백돌이탈출',
        playCountText: '1회',
        scoreText: '69타',
      ),
      _myRank,
      LeaderboardRowData(
        rankText: '15',
        name: '숏게임장인',
        hasAward: false,
        playCountText: '1회',
        scoreText: '88타',
      ),
    ],
    noticeText: '멤버 라운드만 집계해요. 여러 번 쳐도 개인 베스트 1개만 반영돼요.',
    myRankTitleText: '내 순위 · 1회 더 칠 수 있어요',
    myRank: _myRank,
  );

  /// 19:486 D3 대회 결과 — 결과 확정 (운영진)
  static const result = CompetitionResultViewData(
    titleText: '11월 주중 번개',
    isStaff: true,
    confirmBadgeText: '11/11 결과 확정',
    finisherText: '완주 6명',
    awardTitleText: '시상',
    awardList: [
      CompetitionAwardData(titleText: '메달리스트', winnerText: '주말골퍼 · 73타'),
      CompetitionAwardData(titleText: '롱기스트', winnerText: '새벽골퍼 · 278.5m'),
    ],
    rankTitleText: '최종 순위',
    rankTrailingText: '클럽 대회 포인트',
    rankList: [
      FinalRankRowData(
        rankText: '1',
        name: '주말골퍼',
        scoreText: '73타',
        pointText: '–',
        isTopRank: true,
      ),
      FinalRankRowData(
        rankText: '2',
        name: '운영진박',
        scoreText: '76타',
        pointText: '–',
        isTopRank: true,
      ),
      FinalRankRowData(
        rankText: '3',
        name: '장타왕최',
        scoreText: '78타',
        pointText: '–',
        isTopRank: true,
      ),
      FinalRankRowData(
        rankText: '4',
        name: '새벽골퍼',
        scoreText: '81타',
        pointText: '–',
      ),
      FinalRankRowData(
        rankText: '5',
        name: '퍼팅요정',
        scoreText: '83타',
        pointText: '–',
      ),
      FinalRankRowData(
        rankText: '6',
        name: '김마스터 (나)',
        scoreText: '86타',
        pointText: '–',
        isMine: true,
      ),
    ],
  );
}
