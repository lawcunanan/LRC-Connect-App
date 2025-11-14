import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/lottiefiles/book_c_o_m_p/book_c_o_m_p_widget.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/flutter_flow/request_manager.dart';

import 'entry_c_o_m_p_widget.dart' show EntryCOMPWidget;
import 'package:flutter/material.dart';

class EntryCOMPModel extends FlutterFlowModel<EntryCOMPWidget> {
  ///  Local state fields for this component.

  DocumentReference? liReference;

  String mode = 'onSite';

  bool isLoading = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for libdrp widget.
  String? libdrpValue;
  FormFieldController<String>? libdrpValueController;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Stores action output result for [Custom Action - getRankList] action in LeaderBoard widget.
  List<dynamic>? tabRankList;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // Model for bookCOMP component.
  late BookCOMPModel bookCOMPModel;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;

  /// Query cache managers for this widget.

  final _liCacheManager = StreamRequestManager<List<LibraryRecord>>();
  Stream<List<LibraryRecord>> liCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<LibraryRecord>> Function() requestFn,
  }) =>
      _liCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLiCacheCache() => _liCacheManager.clear();
  void clearLiCacheCacheKey(String? uniqueKey) =>
      _liCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    bookCOMPModel = createModel(context, () => BookCOMPModel());
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    bookCOMPModel.dispose();
    loadingCOMPModel.dispose();

    /// Dispose query cache managers for this widget.

    clearLiCacheCache();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
