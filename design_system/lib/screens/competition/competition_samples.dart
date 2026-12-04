import 'competition_list_view.dart';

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
}
