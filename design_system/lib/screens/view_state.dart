/// 화면 상태 — 화면 뷰 공용 (02 flutter-publish 3장, 허브 형식 lowerCamelCase).
///
/// 시안이 있는 상태만 둔다. loading · error 는 시안이 나오면 더한다 (지금은 "시안 없음").
enum ViewState {
  /// 데이터 있음 (목업 시나리오 populated · singleBest)
  loaded,

  /// 기록 없음 — 가상 샘플을 흐리게 깔고 안내 문구를 띄운다 (목업 시나리오 empty)
  empty,
}
