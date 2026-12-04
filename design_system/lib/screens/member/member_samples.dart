import '../share/share_sheets.dart';
import 'contents/member_parts.dart';
import 'join_request_view.dart';
import 'member_list_view.dart';
import 'member_overlays.dart';
import 'member_sheets.dart';

/// 멤버 미리보기 · 골든 데모 값 — 시안 문구 그대로.
class MemberSamples {
  MemberSamples._();

  static const _tabTextList = ['홈', '랭킹', '대회', '멤버'];

  static const _staffRow = MemberRowData(
    initialText: '운',
    name: '운영진박',
    subText: '이번 달 15라운드',
    finishText: '대회 완주 14회',
    finishBadgeText: '10회',
  );

  static const _memberRowList = [
    MemberRowData(
      initialText: '새',
      name: '새벽골퍼',
      subText: '이번 달 7라운드',
      finishText: '대회 완주 9회',
    ),
    MemberRowData(initialText: '백', name: '백돌이탈출', subText: '이번 달 3라운드'),
  ];

  /// 18:1281 E1 멤버 목록 — 운영진 이상 (마스터 본인)
  static const list = MemberListViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    isStaff: true,
    tabTextList: _tabTextList,
    countText: '멤버 16/50',
    inviteText: '초대 코드 공유',
    searchPlaceholderText: '닉네임으로 찾기',
    groupList: [
      MemberGroupData(
        titleText: '마스터',
        rowList: [
          MemberRowData(
            initialText: '김',
            name: '김마스터 (나)',
            subText: '이번 달 7라운드',
            finishText: '대회 완주 52회',
            finishBadgeText: '50회',
          ),
        ],
      ),
      MemberGroupData(titleText: '운영진 1/3', rowList: [_staffRow]),
      MemberGroupData(
        titleText: '멤버 14',
        rowList: [
          ..._memberRowList,
          MemberRowData(
            initialText: '버',
            name: '버디헌터',
            subText: '이번 달 2라운드',
            finishText: '대회 완주 3회',
          ),
        ],
      ),
    ],
  );

  /// 36:555 E1 멤버 목록 — 일반 멤버 보기 (초대 · '…' 없음)
  static const listMember = MemberListViewData(
    clubName: '강남 버디클럽',
    primaryBadgeText: '대표',
    tabTextList: _tabTextList,
    countText: '멤버 16/50',
    searchPlaceholderText: '닉네임으로 찾기',
    groupList: [
      MemberGroupData(
        titleText: '마스터',
        rowList: [
          MemberRowData(
            initialText: '김',
            name: '김마스터',
            subText: '이번 달 7라운드',
            finishText: '대회 완주 52회',
            finishBadgeText: '50회',
          ),
        ],
      ),
      MemberGroupData(titleText: '운영진 1/3', rowList: [_staffRow]),
      MemberGroupData(
        titleText: '멤버 14',
        rowList: [
          ..._memberRowList,
          MemberRowData(
            initialText: '버',
            name: '버디헌터 (나)',
            subText: '이번 달 2라운드',
            finishText: '대회 완주 3회',
          ),
        ],
      ),
    ],
  );

  /// 18:1506 E1-1 멤버 상세 — 마스터가 운영진박을 열었을 때
  static const detail = MemberDetailSheetData(
    titleText: '멤버 상세',
    initialText: '운',
    name: '운영진박',
    roleBadgeText: '엠',
    profileBadgeList: ['운영진', '대표 클럽'],
    joinText: '가입 6개월째',
    monthText: '11월',
    monthLabelText: '이번 달 활동 멤버',
    statList: [
      MemberStatData(labelText: '완주 라운드', valueText: '15회'),
      MemberStatData(labelText: '종합 순위', valueText: '1위', subText: '16명 중'),
      MemberStatData(labelText: '가장 잘한 부문', valueText: '베스트 1위'),
    ],
    shareText: '우리 클럽 141.5점 중 운영진박님이 20점(14%)을 모았어요',
    shareRatio: 0.14,
    shareBadgeText: '이번 달 주간 1위 2회',
    weekTitleText: '주차별 내역',
    weekMonthText: '11월',
    categoryList: ['종합', '베스트 스코어', '클럽 대회', '대회 스코어', '활동'],
    weekList: [
      MemberWeekData(
        weekText: '1주차',
        dateText: '11/1~11/1',
        badgeText: '주간 1위',
        rankText: '1위 / 2명',
      ),
      MemberWeekData(
        weekText: '2주차',
        dateText: '11/2~11/8',
        badgeText: '주간 1위',
        rankText: '1위 / 15명',
      ),
      MemberWeekData(
        weekText: '3주차',
        dateText: '11/9~11/15',
        badgeText: '주간 1위',
        rankText: '1위 / 15명',
      ),
    ],
    weekNoteText: '종합은 주차별 순위만 보여 줘요. 월간 순위는 그달 라운드로 다시 계산해요.',
    competitionTitleText: '클럽 대회',
    finishText: '완주 14회',
    finishBadgeText: '10회',
    medalText: '메달  메달리스트 2 · 롱기스트 1 · 니어리스트 3',
    competitionList: [
      MemberCompetitionData(
        titleText: '11월 주중 번개',
        infoText: '11/11 · 종료',
        resultText: '76타 2위/6명',
      ),
      MemberCompetitionData(
        titleText: '가을 정기전',
        infoText: '12/1 · 진행 중',
        resultText: '65타 1위/10명',
      ),
      MemberCompetitionData(
        titleText: '11월 월례회',
        infoText: '12/1 · 진행 중',
        resultText: '65타 1위/15명',
      ),
    ],
    recordTitleText: '기록',
    recordSubText: '클럽 대회 18홀 n라운드',
    recordList: [
      MemberRecordData(labelText: '베스트', valueText: 'n타'),
      MemberRecordData(labelText: '90일 평균', valueText: 'n타'),
    ],
    honorTitleText: '명예',
    honorBadgeList: ['이달의 멤버 n회'],
    staffTitleText: '운영진만 보여요',
    staffText: '가입 경로(아지트 대회 가입) · 마지막 완주(클럽 대회)',
    masterActionList: ['운영진 해임', '마스터 넘기기'],
    masterDangerText: '강퇴하기',
    reportText: '신고하기',
  );

  /// 18:1656 E3 멤버 관리 — 마스터가 새벽골퍼를 열었을 때
  static const manage = MemberManageSheetData(
    titleText: '멤버 관리',
    name: '새벽골퍼',
    infoText: '멤버 · 가입 6개월째 · 이번 달 7라운드',
    actionList: [
      MemberActionData(iconText: '방패', text: '운영진으로 임명 (1/3)'),
      MemberActionData(iconText: '리본', text: '마스터 넘기기'),
      MemberActionData(iconText: '강퇴', text: '강퇴하기', isBold: true),
    ],
    noticeText: '누르면 확인창이 한 번 더 떠요.',
  );

  /// 18:1947 E2 가입 신청
  static const joinRequest = JoinRequestViewData(
    titleText: '가입 신청 2건',
    noticeText: '지금 멤버 10/30명 · 20명 더 받을 수 있어요',
    cardList: [
      JoinRequestCardData(
        name: '신입골퍼',
        statText: '누적 5라운드 · 평균 79.4타 · 11/9 신청',
        metaText: '소속 클럽 없음 · 주 활동 지역 경기',
      ),
      JoinRequestCardData(
        name: '분당새내기',
        statText: '누적 3라운드 · 평균 85.3타 · 11/10 신청',
        metaText: '소속 클럽 없음 · 주 활동 지역 경기',
      ),
    ],
    rejectText: '거절',
    approveText: '승인',
  );

  /// 44:71 E2-N 새 가입 신청이 들어온 뒤 — 3건
  static const joinRequestNew = JoinRequestViewData(
    titleText: '가입 신청 3건',
    noticeText: '지금 멤버 10/30명 · 20명 더 받을 수 있어요',
    cardList: [
      JoinRequestCardData(
        name: '신입골퍼',
        statText: '누적 5라운드 · 평균 79.4타 · 11/9 신청',
        metaText: '소속 클럽 없음 · 주 활동 지역 경기',
      ),
      JoinRequestCardData(
        name: '분당새내기',
        statText: '누적 3라운드 · 평균 85.3타 · 11/10 신청',
        metaText: '소속 클럽 없음 · 주 활동 지역 경기',
      ),
      JoinRequestCardData(
        name: '재가입대기',
        statText: '누적 3라운드 · 평균 78타 · 11/12 신청',
        metaText: '소속 클럽 없음 · 주 활동 지역 경남',
      ),
    ],
    rejectText: '거절',
    approveText: '승인',
  );

  /// 44:498 E1-1-P 이 클럽을 대표 클럽으로 정하기 확인
  static const setPrimary = MemberConfirmPopupData(
    titleText: '이 클럽을 대표 클럽으로 정할까요?',
    descriptionText: '다음 달 1일부터 바뀌어요. 대표 클럽은 한 달에 한 번 바꿀 수 있어요.',
    cancelText: '취소',
    confirmText: '대표 클럽으로 정하기',
  );

  /// 18:1779 E3-K 강퇴 확인
  static const kick = MemberConfirmPopupData(
    titleText: '새벽골퍼님을 강퇴할까요?',
    descriptionText: '30일 동안 이 클럽에 다시 가입할 수 없어요. 지난 기록은 클럽에 남아요.',
    cancelText: '취소',
    confirmText: '강퇴하기',
  );

  /// 18:1908 E3-M 마스터 넘기기 확인
  static const transferMaster = MemberConfirmPopupData(
    titleText: '새벽골퍼님에게 마스터를 넘길까요?',
    descriptionText: '넘기면 바로 적용돼요. 되돌리려면 새 마스터가 다시 넘겨야 해요.',
    cancelText: '취소',
    confirmText: '마스터 넘기기',
  );

  /// 36:131 E3-A 운영진 임명 확인
  static const appoint = MemberConfirmPopupData(
    titleText: '새벽골퍼님을 운영진으로 임명할까요?',
    descriptionText: '운영진은 가입 신청 처리, 공지 쓰기, 대회 개설, 멤버 강퇴를 할 수 있어요.',
    cancelText: '취소',
    confirmText: '임명하기',
  );

  /// 36:264 E3-D 운영진 해임 확인
  static const dismiss = MemberConfirmPopupData(
    titleText: '운영진박님을 운영진에서 해임할까요?',
    descriptionText: '일반 멤버로 바뀌어요.',
    cancelText: '취소',
    confirmText: '해임하기',
  );

  /// 36:397 G1-M 신고하기 — 멤버 대상 (G1 시트 · 대상 줄 · 글자 수)
  static const report = ReportSheetData(
    titleText: '신고하기',
    targetText: '대상: 새벽골퍼 (멤버)',
    questionText: '신고 이유를 골라 주세요',
    reasonList: ['욕설·비하', '광고·도배', '사칭', '기타'],
    inputPlaceholderText: '한 줄로 알려 주세요 (선택)',
    inputMaxLength: 60,
    noticeText: '신고한 사실은 상대에게 알리지 않아요.',
    cancelText: '취소',
    confirmText: '신고하기',
  );
}
