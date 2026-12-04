import 'club_ranking_overlays.dart';
import 'club_ranking_view.dart';
import 'contents/club_ranking_parts.dart';
import 'ranking_export_view.dart';

/// 내부 랭킹 미리보기 · 골든 데모 값 — 시안 문구 그대로.
class ClubRankingSamples {
  ClubRankingSamples._();

  static const _tabTextList = ['홈', '랭킹', '대회', '멤버'];
  static const _periodList = ['주간', '월간', '전체'];
  static const _categoryList = [
    ClubRankCategoryData(text: '종합'),
    ClubRankCategoryData(text: '베스트 스코어', hasDot: true),
    ClubRankCategoryData(text: '클럽 대회', hasDot: true),
    ClubRankCategoryData(text: '대회 스코어', hasDot: true),
    ClubRankCategoryData(text: '활동', hasDot: true),
  ];
  static const _noteText = '종합 점수에 들어가는 부문이에요. 스코어 부문은 클럽 대회 결과(채택 스코어)만 반영해요.';

  static const _myTotal = ClubRankRowData(
    rankText: '5',
    changeText: '↓1',
    name: '김마스터 (나)',
    subText: '활동 2위 · 클럽 대회 4위',
    scoreText: '55점',
    isMine: true,
  );

  /// 20:153 C1 내부 랭킹 종합 — 운영진
  static const total = ClubRankingViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    isStaff: true,
    tabTextList: _tabTextList,
    periodList: _periodList,
    categoryList: _categoryList,
    noteText: _noteText,
    basisText: '2026년 11월 · 11월 12일 15:47 기준',
    pastRankingText: '지난 랭킹',
    descriptionText: '부문별 (순위 인원 − 내 순위 + 1)점의 합. 기록 없는 부문은 0점',
    rankList: [
      ClubRankRowData(
        rankText: '1',
        isTopRank: true,
        changeText: '–',
        name: '운영진박',
        badgeText: '주간 1위 2회',
        subText: '베스트 1위 · 대회 스코어 1위',
        scoreText: '83점',
      ),
      ClubRankRowData(
        rankText: '2',
        isTopRank: true,
        changeText: '–',
        name: '주말골퍼',
        subText: '클럽 대회 1위 · 대회 스코어 2위',
        scoreText: '68점',
      ),
      _myTotal,
      ClubRankRowData(
        rankText: '16',
        changeText: '–',
        name: '강남새내기',
        subText: '활동 16위',
        scoreText: '1점',
      ),
    ],
    myRankTitleText: '내 순위',
    myRank: _myTotal,
  );

  static const _myBest = ClubRankRowData(
    rankText: '9',
    changeText: '↓1',
    name: '김마스터 (나)',
    scoreText: '81타',
    isMine: true,
  );

  /// 20:308 C2 내부 랭킹 부문별 — 베스트 스코어
  static const best = ClubRankingViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    isStaff: true,
    tabTextList: _tabTextList,
    periodList: _periodList,
    categoryList: _categoryList,
    selectedCategoryIndex: 1,
    noteText: _noteText,
    basisText: '2026년 11월 · 11월 12일 15:47 기준',
    pastRankingText: '지난 랭킹',
    descriptionText: '기간 내 클럽 대회 18홀 라운드 최저 스코어',
    rankList: [
      ClubRankRowData(
        rankText: '1',
        isTopRank: true,
        changeText: '–',
        name: '운영진박',
        scoreText: '65타',
      ),
      ClubRankRowData(
        rankText: '6',
        changeText: 'NEW',
        name: '버디헌터',
        scoreText: '74타',
      ),
      _myBest,
      ClubRankRowData(
        changeText: '–',
        name: '강남새내기',
        scoreText: '기록 없음',
        isMuted: true,
      ),
    ],
    myRankTitleText: '내 순위',
    myRank: _myBest,
  );

  /// 37:1357 C1-H 지난 달 확정 — 등락 · 내 순위 없음
  static const history = ClubRankingViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    isStaff: true,
    tabTextList: _tabTextList,
    periodList: _periodList,
    categoryList: _categoryList,
    noteText: _noteText,
    basisText: '2026년 9월 · 11월 12일 16:53 기준 · 확정',
    pastRankingText: '지난 랭킹',
    descriptionText: '부문별 (순위 인원 − 내 순위 + 1)점의 합. 기록 없는 부문은 0점',
    rankList: [
      ClubRankRowData(
        rankText: '1',
        isTopRank: true,
        name: '재가입대기',
        badgeText: '탈퇴함',
        subText: '활동 1위',
        scoreText: '16점',
      ),
    ],
  );

  /// 20:487 C-P 기간 고르기
  static const periodSheet = RankingPeriodSheetData(
    titleText: '기간 선택',
    periodList: [
      RankingPeriodOptionData(periodText: '2026년 11월', statusText: '진행 중'),
      RankingPeriodOptionData(periodText: '2026년 10월', statusText: '확정'),
      RankingPeriodOptionData(periodText: '2026년 9월', statusText: '확정'),
    ],
  );

  /// 20:556 C4 CSV로 저장 — C1에서 열면 월간 · 종합
  static const export = RankingExportViewData(
    titleText: 'CSV로 저장',
    guideText: '닉네임과 수치만 담겨요.',
    questionText: '무엇을 저장할까요?',
    targetList: [
      ExportTargetData(titleText: '내부 랭킹', subText: '종합 · 월간'),
      ExportTargetData(titleText: '대회 결과', subText: '11월 주중 번개'),
      ExportTargetData(titleText: '활동 점수', subText: '전국 랭킹 내역'),
    ],
    periodTitleText: '기간',
    periodList: _periodList,
    periodPlaceholderText: '현재 기간',
    categoryTitleText: '부문',
    categoryList: ['종합', '베스트 스코어', '클럽 대회', '대회 스코어', '활동'],
    saveText: 'CSV로 저장',
  );
}
