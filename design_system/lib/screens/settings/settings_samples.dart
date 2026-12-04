import '../../assets.dart';
import '../member/member_overlays.dart';
import 'base_store_view.dart';
import 'club_info_edit_view.dart';
import 'club_setting_view.dart';
import 'contents/setting_parts.dart';
import 'dissolve_blocked_view.dart';
import 'join_setting_view.dart';
import 'primary_club_view.dart';
import 'settings_overlays.dart';

/// 클럽 설정 미리보기 · 골든 데모 값 — 시안 문구 그대로.
class SettingsSamples {
  SettingsSamples._();

  static const _mySettingGroup = SettingGroupData(
    titleText: '내 설정',
    rowList: [
      SettingRowData(
        iconAsset: FsAssets.emblemStar,
        titleText: '대표 클럽',
        subText: '강남 버디클럽',
        hasArrow: false,
      ),
      SettingRowData(
        iconAsset: FsAssets.bellThin,
        titleText: '알림 설정',
        subText: '켜짐',
      ),
    ],
  );

  static const _manageGroup = SettingGroupData(
    titleText: '클럽 관리',
    rowList: [
      SettingRowData(iconAsset: FsAssets.megaphone1, titleText: '공지 관리'),
      SettingRowData(
        iconAsset: FsAssets.signInThin,
        titleText: '가입 방식·초대 코드·정원',
        subText: '누구나 바로 가입 · 정원 50명',
      ),
      SettingRowData(iconAsset: FsAssets.taskListLined, titleText: '가입 신청 관리'),
    ],
  );

  static const _masterGroup = SettingGroupData(
    titleText: '마스터 전용',
    rowList: [
      SettingRowData(
        placeholderText: '엠',
        titleText: '클럽 정보',
        subText: '이름·엠블럼·소개·지역',
      ),
      SettingRowData(
        iconAsset: FsAssets.shop3,
        titleText: '아지트',
        subText: '가야스크린골프',
      ),
      SettingRowData(iconAsset: FsAssets.award12, titleText: '마스터 넘기기'),
      SettingRowData(
        iconAsset: FsAssets.trashCanThin,
        titleText: '클럽 해산',
        isBold: true,
      ),
    ],
  );

  static const _leaveRow = SettingRowData(
    iconAsset: FsAssets.logOut8,
    titleText: '클럽 탈퇴',
    subText: '마스터를 넘겨야 탈퇴할 수 있어요',
    isMuted: true,
  );

  /// 19:82 F1 클럽 설정 — 마스터
  static const setting = ClubSettingViewData(
    titleText: '강남 버디클럽 설정',
    groupList: [_mySettingGroup, _manageGroup, _masterGroup],
    leaveRow: _leaveRow,
  );

  /// 44:113 F3-S 가입 방식 저장 뒤 — 정원 51명 · 토스트
  static const settingSaved = ClubSettingViewData(
    titleText: '강남 버디클럽 설정',
    groupList: [
      _mySettingGroup,
      SettingGroupData(
        titleText: '클럽 관리',
        rowList: [
          SettingRowData(iconAsset: FsAssets.megaphone1, titleText: '공지 관리'),
          SettingRowData(
            iconAsset: FsAssets.signInThin,
            titleText: '가입 방식·초대 코드·정원',
            subText: '누구나 바로 가입 · 정원 51명',
          ),
          SettingRowData(
            iconAsset: FsAssets.taskListLined,
            titleText: '가입 신청 관리',
          ),
        ],
      ),
      _masterGroup,
    ],
    leaveRow: _leaveRow,
    toastText: '저장했어요',
  );

  /// 36:681 F1 클럽 설정 — 일반 멤버 보기
  static const settingMember = ClubSettingViewData(
    titleText: '강남 버디클럽 설정',
    groupList: [_mySettingGroup],
    leaveButtonText: '클럽 탈퇴',
  );

  /// 44:468 F1-R 대표 클럽 변경 신청 뒤 — 일반 멤버 보기
  static const settingReserved = ClubSettingViewData(
    titleText: '강남 버디클럽 설정',
    groupList: [
      SettingGroupData(
        titleText: '내 설정',
        rowList: [
          SettingRowData(
            iconAsset: FsAssets.emblemStar,
            titleText: '대표 클럽',
            subText: '강남 버디클럽 · 12월부터 판교 이글스',
          ),
          SettingRowData(
            iconAsset: FsAssets.bellThin,
            titleText: '알림 설정',
            subText: '켜짐',
          ),
        ],
      ),
    ],
    leaveButtonText: '클럽 탈퇴',
  );

  static const _colorNameList = [
    '빨강',
    '주황',
    '노랑',
    '초록',
    '청록',
    '파랑',
    '남색',
    '보라',
    '분홍',
    '회청',
    '검정',
    '흰색',
  ];

  /// 19:225 F1-I 클럽 정보 수정
  static const infoEdit = ClubInfoEditViewData(
    titleText: '클럽 정보',
    guideText: '틀·심볼·색을 골라 엠블럼을 만들어요. 사진은 올릴 수 없어요.',
    emblemText: '엠블럼',
    emblemDescText: '방패 틀 · 심볼 버디 · 파랑 바탕 · 흰 심볼',
    frameTitleText: '틀 12종',
    frameIconList: [
      FsAssets.emblemCircle,
      FsAssets.emblemShield,
      FsAssets.emblemStar,
      FsAssets.emblemHexagon,
      FsAssets.emblemRhombus,
      FsAssets.emblemSquare,
      FsAssets.emblemSquare,
      FsAssets.emblemPentagon,
      FsAssets.emblemOctagon,
      FsAssets.emblemFlag,
      FsAssets.emblemGear,
      FsAssets.emblemCrown,
    ],
    selectedFrameIndex: 1,
    symbolTitleText: '심볼 40종',
    symbolSubText: ' · 또는 클럽명 1~2글자',
    symbolTextChipText: '글자',
    symbolList: [
      null,
      null,
      null,
      null,
      '버디',
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
    ],
    selectedSymbolIndex: 4,
    backgroundColorTitleText: '바탕색',
    backgroundColorSubText: ' 클럽 대표 색이 돼요',
    colorNameList: _colorNameList,
    selectedBackgroundIndex: 5,
    symbolColorTitleText: '심볼색',
    selectedSymbolColorIndex: 11,
    nameTitleText: '클럽 이름',
    nameValueText: '강남 버디클럽',
    introTitleText: '소개',
    introValueText: '강남 아지트에서 매주 모이는 주중·주말 라운드 클럽',
    regionTitleText: '지역',
    regionText: '경남 · 아지트 매장 지역을 따라가요',
    saveText: '저장',
  );

  /// 44:206 F1-I-S 클럽 정보 저장 뒤 — 토스트
  static final infoEditSaved = infoEdit.withToast('클럽 정보를 저장했어요');

  /// 19:263 F2 아지트
  static const baseStore = BaseStoreViewData(
    titleText: '아지트',
    currentLabelText: '지금 아지트',
    current: BaseStoreData(name: '가야스크린골프', regionText: '경남'),
    descriptionText:
        '아지트 대회는 일반 대회와 별도로 한 달에 4회까지 개설할 수 있어요. 탐색에서는 이 매장 이용자에게 먼저 보여요. 클럽 지역도 아지트 매장이 있는 시·도로 바뀌어요.',
    changeTitleText: '다른 매장으로 바꾸기',
    searchPlaceholderText: '매장 이름이나 지역으로 찾기',
    storeList: [
      BaseStoreData(name: '가야스크린골프', regionText: '경남'),
      BaseStoreData(name: '고정할부 매장C', regionText: '경기'),
    ],
    noticeText: '아지트는 한 달에 한 번 바꿀 수 있어요. \n바꾸면 다음 달 1일부터 적용돼요.',
    submitText: '아지트로 정하기',
  );

  /// 19:324 F3 가입 방식 · 초대 코드 · 정원
  static const joinSetting = JoinSettingViewData(
    titleText: '가입 방식',
    joinTypeTitleText: '가입 방식',
    optionList: [
      JoinSettingOptionData(
        titleText: '누구나 바로 가입 (기본)',
        descTextList: [
          '가입 버튼을 누르면 바로 멤버가 돼요',
          '아지트 대회에 참가하는 사람은 입장할 때 동의하고 멤버가 돼요',
        ],
      ),
      JoinSettingOptionData(
        titleText: '운영진 승인 후 가입',
        descTextList: ['운영진이 신청을 확인하고 받아요', '아지트 대회에 참가해도 키오스크에서는 가입되지 않아요'],
      ),
      JoinSettingOptionData(
        titleText: '초대 코드로만 가입',
        descTextList: [
          '초대 코드를 받은 사람만 가입할 수 있어요',
          '아지트 대회에 참가해도 키오스크에서는 가입되지 않아요',
        ],
      ),
    ],
    selectedOptionIndex: 0,
    inviteTitleText: '초대 코드',
    codeText: 'GNBD-4821',
    codeActionList: ['복사', '공유', '새 코드 만들기'],
    linkText: 'http://10.230.100.107:8088/#/invite/GNBD-4821',
    inviteNoticeText: '초대 코드로 가입하면 승인 없이 바로 멤버가 돼요. 가입 방식과 상관없이 쓸 수 있어요.',
    capacityTitleText: '정원',
    capacitySubText: '5~100명 · 지금 16명',
    capacityText: '50명',
    capacityNoticeText: '정원은 현재 인원보다 적게 정할 수 없어요.',
    saveText: '저장',
  );

  /// 19:946 F1-T 마스터 넘기기 시트
  static const transfer = MasterTransferSheetData(
    titleText: '누구에게 마스터를 넘길까요?',
    memberList: [
      TransferMemberData(name: '운영진박', infoText: '운영진 · 이번 달 15라운드'),
      TransferMemberData(name: '새벽골퍼', infoText: '멤버 · 이번 달 7라운드'),
      TransferMemberData(name: '백돌이탈출', infoText: '멤버 · 이번 달 3라운드'),
    ],
  );

  /// 19:977 F6 클럽 해산 확인 — 막힘
  static const dissolveBlocked = DissolveBlockedViewData(
    titleText: '강남 버디클럽 설정',
    warningText: '진행 중인 대회가 끝나야 해산할 수 있어요',
  );

  /// 19:1007 F1-L 클럽 탈퇴 확인
  static const leave = MemberConfirmPopupData(
    titleText: '강남 버디클럽에서 탈퇴할까요?',
    descriptionText: '탈퇴하면 90일 동안 이 클럽에 다시 가입할 수 없어요.',
    cancelText: '취소',
    confirmText: '탈퇴하기',
  );

  /// 19:1052 F4 대표 클럽 바꾸기
  static const primaryClub = PrimaryClubViewData(
    titleText: '대표 클럽',
    guideText: '대표 클럽에 내 일반 라운드와 활동 점수가 쌓여요. 2차 클럽 리그도 대표 클럽으로 나가요.',
    currentLabelText: '지금 대표 클럽',
    currentClubName: '강남 버디클럽',
    currentBadgeText: '대표',
    optionLabelText: '바꿀 클럽 선택',
    optionList: [PrimaryClubOptionData(clubName: '판교 이글스', roleText: '멤버')],
    effectText: '12월 1일부터 바뀌어요. 11월 기록은 강남 버디클럽에 그대로 남아요.',
    noticeText: '대표 클럽 변경은 한 달에 한 번 신청할 수 있어요.',
    submitText: '변경 신청',
  );

  /// 44:396 F4-R 대표 클럽 변경 신청 뒤
  static const primaryClubReserved = PrimaryClubViewData(
    titleText: '대표 클럽',
    guideText: '대표 클럽에 내 일반 라운드와 활동 점수가 쌓여요. 2차 클럽 리그도 대표 클럽으로 나가요.',
    currentLabelText: '지금 대표 클럽',
    currentClubName: '강남 버디클럽',
    currentBadgeText: '대표',
    reservedText: '12월 1일부터 판교 이글스',
    reservedCancelText: '신청 취소',
    optionLabelText: '바꿀 클럽 선택',
    optionList: [PrimaryClubOptionData(clubName: '판교 이글스', roleText: '멤버')],
    effectText: '12월 1일부터 바뀌어요. 11월 기록은 강남 버디클럽에 그대로 남아요.',
    noticeText: '대표 클럽 변경은 한 달에 한 번 신청할 수 있어요.',
    submitText: '변경 신청',
    toastText: '12월 1일부터 대표 클럽이 바뀌어요',
  );

  /// 44:435 F4-C 변경 신청 취소 확인 — 설명 없이 제목만
  static const primaryClubCancel = MemberConfirmPopupData(
    titleText: '대표 클럽 변경 신청을 취소할까요?',
    cancelText: '취소',
    confirmText: '신청 취소',
  );
}
