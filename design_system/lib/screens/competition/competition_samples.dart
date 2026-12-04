import '../explore/contents/club_detail_parts.dart' show InfoRowData;
import 'competition_create_confirm_view.dart';
import 'competition_create_view.dart';
import 'competition_detail_view.dart';
import 'competition_list_view.dart';
import 'competition_overlays.dart';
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

  /// 19:611 D4 대회 개설 — 아지트 매장 고름 · '다음' 비활성
  static const create = CompetitionCreateViewData(
    titleText: '대회 개설',
    quotaText: '이번 달 일반 대회 2/4회 · 아지트 대회 1/4회 개설했어요',
    nameTitleText: '대회 이름',
    nameSubText: '목록에서 잘리지 않게 짧게 지어 주세요',
    namePlaceholderText: '11월 월례회',
    nameCountText: '0/20',
    periodTitleText: '기간',
    periodSubText: '같은 달 안에서 1일~4주까지 정할 수 있어요',
    startDateText: '11/13 (금)',
    endDateText: '11/19 (목)',
    courseTitleText: '코스',
    courseText: '레이크 코스',
    holeList: ['9홀', '18홀'],
    selectedHoleIndex: 1,
    modeTitleText: '경기 방식',
    modeList: ['스트로크', '신페리오'],
    selectedModeIndex: 1,
    envTitleText: '환경',
    envList: [
      CompetitionOptionData(labelText: '바람', valueText: '바람 없음'),
      CompetitionOptionData(labelText: '그린 난이도', valueText: '쉬움'),
      CompetitionOptionData(labelText: '멀리건', valueText: '없음'),
    ],
    playCountTitleText: '참가 횟수',
    playCountSubText: '베스트 1개만 반영돼요',
    playCountText: '3회',
    storeTitleText: '매장 지정',
    storeSubText: '정한 매장에서 친 라운드만 인정해요',
    storeList: [
      CompetitionStoreData(nameText: '가야스크린골프', badgeText: '아지트'),
      CompetitionStoreData(nameText: '다른 매장 선택'),
      CompetitionStoreData(nameText: '모든 매장'),
    ],
    selectedStoreIndex: 0,
    storeGuideText: '아지트 대회라 일반 대회 횟수는 그대로예요.\n개설하면 이번 달 아지트 대회는 2/4회가 돼요.',
    storeNoticeText: '참가하는 사람은 입장할 때 동의하고 이 클럽 멤버가 돼요',
    awardTitleText: '시상',
    awardList: ['메달리스트', '롱기스트', '니어리스트'],
    targetTitleText: '참가 대상',
    targetText: '클럽 멤버 + 입장하며 가입한 참가자',
    targetNoticeText: '참가 대상은 바꿀 수 없어요. 멤버가 아닌 사람의 라운드는 집계에서 빠져요.',
    nextText: '다음',
  );

  /// 19:655 D5 대회 개설 확인
  static const createConfirm = CompetitionCreateConfirmViewData(
    titleText: '대회 개설',
    headlineText: '[강남 버디클럽] 테스트',
    questionText: '이대로 대회를 개설할까요?',
    infoRowList: [
      InfoRowData(labelText: '대회 이름', valueText: '[강남 버디클럽] 테스트'),
      InfoRowData(labelText: '기간', valueText: '11/13 ~ 11/19 (7일)'),
      InfoRowData(labelText: '코스', valueText: '레이크 코스 18홀 · 신페리오'),
      InfoRowData(labelText: '참가 횟수', valueText: '1인 3회'),
      InfoRowData(labelText: '매장', valueText: '모든 매장'),
    ],
    alarmText: '개설하면 멤버 16명에게 알림이 가요.\n이번 달 일반 대회는 3/4회가 돼요.',
    noticeText: '대회가 시작되기 전까지는 개설자와 마스터가 수정할 수 있어요.\n시작 전에 취소하면 개설 횟수에서 빠져요.',
    editText: '수정',
    confirmText: '대회 개설',
  );

  /// 37:264 D2-M 대회 상세 — 일반 멤버 참가 전
  static const detailMember = CompetitionDetailViewData(
    titleText: '가을 정기전',
    badgeTextList: ['진행 중 · D-18', '스트로크'],
    infoRowList: [
      InfoRowData(labelText: '기간', valueText: '11/1(일) ~ 11/30(월)'),
      InfoRowData(labelText: '코스', valueText: '레이크 코스 · 18홀'),
      InfoRowData(labelText: '참가 횟수', valueText: '1인 3회 · 베스트 1개만 반영'),
      InfoRowData(labelText: '매장', valueText: '모든 매장'),
      InfoRowData(labelText: '환경', valueText: '바람 보통 · 그린 보통 · 멀리건 없음'),
      InfoRowData(labelText: '시상', valueText: '메달리스트'),
      InfoRowData(labelText: '개설자', valueText: '운영진박'),
    ],
    hasMenu: false,
    leaderboardTitleText: '리더보드',
    leaderboardList: [
      LeaderboardRowData(
        rankText: '1',
        name: '운영진박',
        playCountText: '3회',
        scoreText: '65타',
      ),
      LeaderboardRowData(
        rankText: '10',
        name: '홀인원꿈나무',
        hasAward: false,
        playCountText: '1회',
        scoreText: '83타',
      ),
    ],
    myRankTitleText: '내 순위 · 3회 더 칠 수 있어요',
    myRankEmptyText: '아직 안 쳤어요',
  );

  /// 37:349 D2-C 대회 취소 확인
  static const cancel = CompetitionCancelPopupData(
    titleText: '대회를 취소할까요?',
    descriptionText: '참가 기록은 일반 라운드로 남아요. 시작한 뒤에 취소하면 이번 달 개설 횟수에 들어가요.',
    cancelText: '취소',
    confirmText: '대회 취소',
  );

  /// 37:441 D3-S 대회 결과 공유 시트
  static const share = CompetitionShareSheetData(
    titleText: '공유하기',
    cardTitleText: '11월 주중 번개',
    cardSubText: '11/11 결과 확정',
    copyLinkText: '링크 복사',
    linkText: 'http://10.230.100.107:8088/#/share/competition/90003',
    inviteLinkText: '초대 링크 만들기',
    noticeText: '멤버가 아닌 사람이 열면 리더보드 대신 클럽 소개가 보여요',
  );

  /// 37:577 D4-P 날짜 선택기 — 2026년 11월 · 12일 오늘 · 13일 고름
  static const datePicker = CompetitionDatePickerData(
    captionText: '날짜 선택',
    dateText: '11월 13일 (금)',
    monthText: '2026년 11월 ▾',
    weekLabelList: ['일', '월', '화', '수', '목', '금', '토'],
    leadingBlankCount: 0,
    dayStateList: [
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.disabled,
      CompetitionDayState.today,
      CompetitionDayState.selected,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
      CompetitionDayState.default_,
    ],
    cancelText: '취소',
    confirmText: '확인',
  );

  /// 37:841 D4-M 코스 드롭다운 목록
  static const courseOptionList = ['레이크 코스', '마운틴 코스', '오션 코스', '밸리 코스'];

  /// 37:981 D4-S 매장 고르기 시트
  static const storeSheet = CompetitionStoreSheetData(
    titleText: '매장 선택',
    searchPlaceholderText: '매장 이름이나 지역으로 찾기',
    placeholderText: '매장',
    storeList: [
      CompetitionStoreOptionData(nameText: '가야스크린골프', regionText: '경남'),
      CompetitionStoreOptionData(nameText: '고정할부 매장C', regionText: '경기'),
      CompetitionStoreOptionData(nameText: '고정할부 매장F', regionText: '경기'),
      CompetitionStoreOptionData(nameText: '고정할부 매장H', regionText: '경기'),
      CompetitionStoreOptionData(nameText: '기술지원', regionText: '경기'),
      CompetitionStoreOptionData(nameText: '논현', regionText: '서울'),
      CompetitionStoreOptionData(nameText: '뉴마음골프', regionText: '경기'),
      CompetitionStoreOptionData(nameText: '더미매장1', regionText: '대전'),
    ],
  );

  /// 42:927 D1-U 대회 목록 — 진행 예정 필터 (방금 개설한 대회)
  static const listUpcoming = CompetitionListViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: _tabs,
    isStaff: true,
    quotaText: '이번 달 일반 대회 3/4회',
    quotaSubText: '아지트 대회 1/4회 · 별도 집계',
    openText: '+ 대회 개설',
    filterTextList: _filters,
    selectedFilterIndex: 1,
    competitionList: [
      CompetitionListItemData(
        typeBadgeText: '신페리오',
        placeBadgeText: '모든 매장',
        titleText: '[강남 버디클럽] 테스트(지울 예정)',
        holeText: '18홀',
        statusText: '진행 예정',
        isOngoing: true,
        periodText: '11/13~11/19',
        resultText: '참가 0명',
      ),
    ],
    guideText: _guide,
  );

  /// 42:1027 D1-C 대회 목록 — 취소한 뒤 (토스트)
  static const listCanceled = CompetitionListViewData(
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
    toastText: '대회를 취소했어요. 개설 횟수에서도 빠졌어요.',
  );

  static const _upcomingInfoRowList = [
    InfoRowData(labelText: '기간', valueText: '11/13(금) ~ 11/19(목)'),
    InfoRowData(labelText: '코스', valueText: '레이크 코스 · 18홀'),
    InfoRowData(labelText: '참가 횟수', valueText: '1인 3회 · 베스트 1개만 반영'),
    InfoRowData(labelText: '매장', valueText: '모든 매장'),
    InfoRowData(labelText: '환경', valueText: '바람 없음 · 그린 쉬움 · 멀리건 없음'),
    InfoRowData(labelText: '개설자', valueText: '김마스터'),
  ];

  /// 42:700 D2-U 대회 상세 — 진행 예정 · 방금 개설 (토스트)
  static const detailUpcoming = CompetitionDetailViewData(
    titleText: '[강남 버디클럽] 테스트(지울 예정)',
    badgeTextList: ['진행 예정', '신페리오'],
    isFirstBadgeDark: false,
    infoRowList: _upcomingInfoRowList,
    leaderboardTitleText: '리더보드',
    leaderboardSubText: '11월 12일 17:10 기준',
    leaderboardList: [],
    leaderboardEmptyText: '아직 완주한 멤버가 없어요',
    noticeText: '멤버 라운드만 집계해요. 여러 번 쳐도 개인 베스트 1개만 반영돼요.',
    myRankTitleText: '내 순위 · 3회 더 칠 수 있어요',
    myRankEmptyText: '아직 안 쳤어요',
    toastText: '대회를 개설했어요',
  );

  /// 42:785 D2-U 앱바 '목록' 메뉴 — 진행 예정 상태
  static const upcomingMenuList = ['대회 수정', '대회 취소'];

  /// 42:1129 D2-X 대회 상세 — 취소됨
  static const detailCanceled = CompetitionDetailViewData(
    titleText: '[강남 버디클럽] 테스트(지울 예정)',
    badgeTextList: ['취소됨', '신페리오'],
    isFirstBadgeDark: false,
    infoRowList: _upcomingInfoRowList,
    hasMenu: false,
    leaderboardTitleText: '리더보드',
    leaderboardSubText: '11월 12일 17:10 기준',
    leaderboardList: [],
    leaderboardEmptyText: '아직 완주한 멤버가 없어요',
    noticeText: '멤버 라운드만 집계해요. 여러 번 쳐도 개인 베스트 1개만 반영돼요.',
    myRankTitleText: '내 순위',
  );

  /// 42:798 D4-E 대회 수정 — 모든 매장 · 시상 안 함
  static const edit = CompetitionCreateViewData(
    titleText: '대회 수정',
    quotaText: '이번 달 일반 대회 3/4회 · 아지트 대회 1/4회 개설했어요',
    nameTitleText: '대회 이름',
    nameSubText: '목록에서 잘리지 않게 짧게 지어 주세요',
    namePlaceholderText: '[강남 버디클럽] 테스트(지울 예정)',
    nameCountText: '10/20',
    periodTitleText: '기간',
    periodSubText: '같은 달 안에서 1일~4주까지 정할 수 있어요',
    startDateText: '11/13 (금)',
    endDateText: '11/19 (목)',
    courseTitleText: '코스',
    courseText: '레이크 코스',
    holeList: ['9홀', '18홀'],
    selectedHoleIndex: 1,
    modeTitleText: '경기 방식',
    modeList: ['스트로크', '신페리오'],
    selectedModeIndex: 1,
    envTitleText: '환경',
    envList: [
      CompetitionOptionData(labelText: '바람', valueText: '바람 없음'),
      CompetitionOptionData(labelText: '그린 난이도', valueText: '쉬움'),
      CompetitionOptionData(labelText: '멀리건', valueText: '없음'),
    ],
    playCountTitleText: '참가 횟수',
    playCountSubText: '베스트 1개만 반영돼요',
    playCountText: '3회',
    storeTitleText: '매장 지정',
    storeSubText: '정한 매장에서 친 라운드만 인정해요',
    storeList: [
      CompetitionStoreData(nameText: '가야스크린골프', badgeText: '아지트'),
      CompetitionStoreData(nameText: '다른 매장 선택'),
      CompetitionStoreData(nameText: '모든 매장'),
    ],
    selectedStoreIndex: 2,
    storeGuideText: '일반 대회 1회를 써서 이번 달 일반 대회는 4/4회가 돼요.',
    awardTitleText: '시상',
    awardList: ['메달리스트', '롱기스트', '니어리스트'],
    targetTitleText: '참가 대상',
    targetText: '클럽 멤버 전체',
    nextText: '다음',
  );
}
