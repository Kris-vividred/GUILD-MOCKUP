import '../explore/contents/club_detail_parts.dart';
import 'share_preview_view.dart';
import 'share_sheets.dart';

/// 공유 · 신고 메뉴 샘플 — 시안 문구 그대로 (골든 · 미리보기용).
class ShareSamples {
  ShareSamples._();

  /// 27:370 G1 신고하기 시트
  static const report = ReportSheetData(
    titleText: '신고하기',
    targetText: '대상: 봉은사로 퇴근골프 (클럽)',
    questionText: '신고 이유를 골라 주세요',
    reasonList: ['욕설·비하', '광고·도배', '사칭', '기타'],
    inputPlaceholderText: '한 줄로 알려 주세요 (선택)',
    noticeText: '신고한 사실은 상대에게 알리지 않아요.',
    cancelText: '취소',
    confirmText: '신고하기',
  );

  /// 36:819 G1-N 신고하기 — 공지 대상 (G1 시트 · 대상 줄만 다름)
  static const reportNotice = ReportSheetData(
    titleText: '신고하기',
    targetText: '대상: “11월 월례회 안내” (공지)',
    questionText: '신고 이유를 골라 주세요',
    reasonList: ['욕설·비하', '광고·도배', '사칭', '기타'],
    inputPlaceholderText: '한 줄로 알려 주세요 (선택)',
    noticeText: '신고한 사실은 상대에게 알리지 않아요.',
    cancelText: '취소',
    confirmText: '신고하기',
  );

  /// 28:8 G2 공유 시트
  static const share = ShareSheetData(
    titleText: '공유하기',
    clubName: '봉은사로 퇴근골프',
    introText: '서울 봉은사로 퇴근골프 — 아지트에서 함께 쳐요',
    previewNoticeText: '카카오톡에는 이 카드가 미리보기로 보여요',
    copyLinkText: '링크 복사',
    linkText: 'http://10.230.100.107:8088/#/share/club/8',
    guestNoticeText: '멤버가 아닌 사람이 열면 리더보드 대신 클럽 소개가 보여요',
    primaryText: '추가 가입',
  );

  /// 28:84 G2-1 링크 미리보기
  static const preview = SharePreviewViewData(
    addressText: '브라우저 · share/club/8',
    clubName: '봉은사로 퇴근골프',
    infoText: '서울 · 멤버 15/30 · 누구나 바로 가입',
    introText: '서울 봉은사로 퇴근골프 — 아지트에서 함께 쳐요',
    infoRowList: [
      InfoRowData(labelText: '아지트', valueText: 'ENC FS 매장'),
      InfoRowData(labelText: '이번 달 전국 순위', valueText: '4위'),
    ],
    guideText: '앱에서 열면 바로 가입할 수 있어요',
    openAppText: '앱으로 열기',
    installText: '앱 설치하기',
    footnoteText: '설치하고 로그인하면 이 클럽 화면으로 바로 이동해요',
  );
}
