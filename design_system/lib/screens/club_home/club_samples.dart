import 'club_home_view.dart';
import 'club_notice_popup.dart';
import 'club_switch_sheet.dart';
import 'notice_delete_popup.dart';
import 'notice_write_view.dart';

/// 내 클럽 메뉴 샘플 — 시안 문구 그대로 (골든 · 미리보기용).
class ClubSamples {
  ClubSamples._();

  static const _monthlyNotice =
      '이번 달 월례회는 아지트에서 한 달 내내 열려요.\n'
      '1인 3회까지 치고 베스트 1개가 들어가요.\n'
      '시상: 메달리스트·롱기스트·니어리스트';

  /// 18:130 B1 내 클럽 홈 (운영진)
  static const home = ClubHomeViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: ['홈', '랭킹', '대회', '멤버'],
    isStaff: true,
    noticeTitleText: '공지',
    writeNoticeText: '공지 쓰기',
    noticeList: [
      ClubNoticeData(
        titleText: '11월 월례회 안내',
        bodyText: _monthlyNotice,
        metaText: '김마스터 · 11/6',
        isPinned: true,
      ),
      ClubNoticeData(
        titleText: '가을 정기전 참가 안내',
        bodyText: '가을 정기전은 어느 매장에서 쳐도 돼요.\n레이크 코스 18홀, 스트로크.',
        metaText: '운영진박 · 11/8',
      ),
    ],
    competitionTitleText: '진행 중 대회',
    openCompetitionText: '대회 개설',
    leaderboardText: '리더보드',
    competitionList: [
      ClubCompetitionData(
        titleText: '가을 정기전',
        infoText: '18홀 · 스트로크 · D-18',
        statusText: '참가 10명 · 9위',
      ),
      ClubCompetitionData(
        titleText: '11월 월례회',
        infoText: '18홀 · 스트로크 · D-18',
        statusText: '참가 15명 · 9위',
        badgeText: '아지트',
      ),
    ],
    monthlyTitleText: '10월 이달의 멤버',
    monthlyMemberName: '운영진박',
    monthlyRankText: '월간 종합 1위',
    activityTitleText: '활동',
    activitySubText: '클럽 소식이 자동으로 올라와요',
    activityList: [
      ClubActivityData(text: '11월 주중 번개 결과가 확정됐어요', dateText: '어제'),
      ClubActivityData(text: '새 공지: 가을 정기전 참가 안내', dateText: '일요일'),
      ClubActivityData(text: '퍼팅요정님이 베스트 스코어를 새로 썼어요', dateText: '토요일'),
    ],
    navTextList: ['클럽', '랭킹', '탐색', 'MY 클럽'],
  );

  /// B1 일반 멤버 — 운영진 동작(공지 쓰기 · … · 대회 개설) 숨김
  static const homeMember = ClubHomeViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: ['홈', '랭킹', '대회', '멤버'],
    noticeTitleText: '공지',
    writeNoticeText: '공지 쓰기',
    noticeList: [
      ClubNoticeData(
        titleText: '11월 월례회 안내',
        bodyText: _monthlyNotice,
        metaText: '김마스터 · 11/6',
        isPinned: true,
      ),
      ClubNoticeData(
        titleText: '가을 정기전 참가 안내',
        bodyText: '가을 정기전은 어느 매장에서 쳐도 돼요.\n레이크 코스 18홀, 스트로크.',
        metaText: '운영진박 · 11/8',
      ),
    ],
    competitionTitleText: '진행 중 대회',
    openCompetitionText: '대회 개설',
    leaderboardText: '리더보드',
    competitionList: [
      ClubCompetitionData(
        titleText: '가을 정기전',
        infoText: '18홀 · 스트로크 · D-18',
        statusText: '참가 10명 · 7위',
      ),
    ],
    monthlyTitleText: '10월 이달의 멤버',
    monthlyMemberName: '운영진박',
    monthlyRankText: '월간 종합 1위',
    activityTitleText: '활동',
    activitySubText: '클럽 소식이 자동으로 올라와요',
    activityList: [
      ClubActivityData(text: '11월 주중 번개 결과가 확정됐어요', dateText: '어제'),
    ],
    navTextList: ['클럽', '랭킹', '탐색', 'MY 클럽'],
  );

  /// 18:220 B1-N 공지 보기
  static const notice = ClubNoticePopupData(
    titleText: '11월 월례회 안내',
    bodyText: _monthlyNotice,
    reportText: '신고',
    closeText: '닫기',
  );

  /// 18:339 B2 클럽 전환 시트
  static const clubSwitch = ClubSwitchSheetData(
    titleText: '내 클럽 2/10',
    clubList: [
      SwitchClubData(
        clubName: '강남 버디클럽',
        subText: '멤버 · 새 소식 2',
        primaryBadgeText: '대표',
      ),
      SwitchClubData(clubName: '판교 이글스', subText: '멤버'),
    ],
    selectedIndex: 0,
    changePrimaryText: '대표 클럽 바꾸기',
    exploreText: '다른 클럽 둘러보기',
    inviteCodeText: '초대 코드 입력',
  );

  /// 18:394 F5 공지 쓰기 — 고정 공지 '…' 메뉴 열림
  static const noticeWrite = NoticeWriteViewData(
    titleText: '공지 쓰기',
    postText: '올리기',
    titlePlaceholderText: '제목',
    bodyPlaceholderText: '멤버에게 꼭 알려야 할 내용을 적어 주세요',
    maxLength: 500,
    pinText: '홈 맨 위에 고정',
    alertText: '올리면 멤버에게 “새 공지” 알림이 가요.',
    pastTitleText: '지난 공지',
    pastNoticeList: [
      PastNoticeData(
        titleText: '11월 월례회 안내',
        metaText: '11/6 · 김마스터',
        menuTextList: ['수정', '고정 해제', '삭제'],
      ),
      PastNoticeData(
        titleText: '가을 정기전 참가 안내',
        metaText: '11/8 · 운영진박',
        menuTextList: ['수정', '홈 맨 위에 고정', '삭제'],
      ),
    ],
    openMenuIndex: 0,
  );

  /// 36:938 F5-D 공지 지우기 확인
  static const noticeDelete = NoticeDeletePopupData(
    titleText: '이 공지를 삭제할까요?',
    cancelText: '취소',
    confirmText: '삭제',
  );

  /// 43:715 B1-P 내 클럽 홈 — 공지 올린 직후 (토스트)
  static const homePosted = ClubHomeViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: ['홈', '랭킹', '대회', '멤버'],
    isStaff: true,
    noticeTitleText: '공지',
    writeNoticeText: '공지 쓰기',
    noticeList: [
      ClubNoticeData(
        titleText: '11월 월례회 안내',
        bodyText: _monthlyNotice,
        metaText: '김마스터 · 11/6',
        isPinned: true,
      ),
      ClubNoticeData(
        titleText: '테스트 공지(지울 예정)',
        bodyText: '화면 확인용 테스트 공지예요. 곧 지워요.',
        metaText: '김마스터 · 11/12',
      ),
      ClubNoticeData(
        titleText: '가을 정기전 참가 안내',
        bodyText: '가을 정기전은 어느 매장에서 쳐도 돼요.\n레이크 코스 18홀, 스트로크.',
        metaText: '운영진박 · 11/8',
      ),
    ],
    competitionTitleText: '진행 중 대회',
    openCompetitionText: '대회 개설',
    leaderboardText: '리더보드',
    competitionList: [
      ClubCompetitionData(
        titleText: '가을 정기전',
        infoText: '18홀 · 스트로크 · D-18',
        statusText: '참가 10명 · 9위',
      ),
      ClubCompetitionData(
        titleText: '11월 월례회',
        infoText: '18홀 · 스트로크 · D-18',
        statusText: '참가 15명 · 9위',
        badgeText: '아지트',
      ),
    ],
    monthlyTitleText: '10월 이달의 멤버',
    monthlyMemberName: '운영진박',
    monthlyRankText: '월간 종합 1위',
    activityTitleText: '활동',
    activitySubText: '클럽 소식이 자동으로 올라와요',
    activityList: [
      ClubActivityData(text: '새 공지: 테스트 공지(지울 예정)', dateText: '방금'),
      ClubActivityData(text: '11월 주중 번개 결과가 확정됐어요', dateText: '어제'),
      ClubActivityData(text: '새 공지: 가을 정기전 참가 안내', dateText: '일요일'),
      ClubActivityData(text: '퍼팅요정님이 베스트 스코어를 새로 썼어요', dateText: '토요일'),
    ],
    navTextList: ['클럽', '랭킹', '탐색', 'MY 클럽'],
    toastText: '공지를 올렸어요',
  );

  /// 43:870 F5-X 공지 쓰기 — 공지를 지운 뒤 (토스트)
  static const noticeWriteDeleted = NoticeWriteViewData(
    titleText: '공지 쓰기',
    postText: '올리기',
    titlePlaceholderText: '제목',
    bodyPlaceholderText: '멤버에게 꼭 알려야 할 내용을 적어 주세요',
    maxLength: 500,
    pinText: '홈 맨 위에 고정',
    alertText: '올리면 멤버에게 “새 공지” 알림이 가요.',
    pastTitleText: '지난 공지',
    pastNoticeList: [
      PastNoticeData(
        titleText: '11월 월례회 안내',
        metaText: '11/6 · 김마스터',
        menuTextList: ['수정', '고정 해제', '삭제'],
      ),
      PastNoticeData(
        titleText: '가을 정기전 참가 안내',
        metaText: '11/8 · 운영진박',
        menuTextList: ['수정', '홈 맨 위에 고정', '삭제'],
      ),
    ],
    toastText: '공지를 삭제했어요',
  );

  /// 43:925 B2-R 클럽 전환 시트 — 대표 클럽 변경 신청 중
  static const clubSwitchReserved = ClubSwitchSheetData(
    titleText: '내 클럽 2/10',
    clubList: [
      SwitchClubData(
        clubName: '강남 버디클럽',
        subText: '멤버 · 새 소식 2',
        primaryBadgeText: '대표',
      ),
      SwitchClubData(
        clubName: '판교 이글스',
        subText: '멤버',
        primaryBadgeText: '12월부터 대표',
      ),
    ],
    selectedIndex: 0,
    reserveNoticeText: '12월 1일부터 대표 클럽이 판교 이글스로 바뀌어요.',
    changePrimaryText: '대표 클럽 바꾸기',
    exploreText: '다른 클럽 둘러보기',
    inviteCodeText: '초대 코드 입력',
  );
}
