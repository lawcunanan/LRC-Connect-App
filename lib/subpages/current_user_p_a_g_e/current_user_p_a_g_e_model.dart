import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/lottiefiles/book_c_o_m_p/book_c_o_m_p_widget.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'current_user_p_a_g_e_widget.dart' show CurrentUserPAGEWidget;
import 'package:flutter/material.dart';

class CurrentUserPAGEModel extends FlutterFlowModel<CurrentUserPAGEWidget> {
  ///  Local state fields for this page.

  String? search;

  String? monitorType = 'onSite';

  String? usType = 'All Type';

  String? loStatus = 'Active';

  String? liReference;

  bool isLoading = false;

  String? type = 'All Type';

  ///  State fields for stateful widgets in this page.

  // State field(s) for usSearch widget.
  FocusNode? usSearchFocusNode;
  TextEditingController? usSearchTextController;
  String? Function(BuildContext, String?)? usSearchTextControllerValidator;
  // Stores action output result for [Custom Action - secureText] action in IconButton widget.
  String? secureLib;
  // State field(s) for Tab widget.
  TabController? tabController;
  int get tabCurrentIndex => tabController != null ? tabController!.index : 0;
  int get tabPreviousIndex =>
      tabController != null ? tabController!.previousIndex : 0;

  // Stores action output result for [Custom Action - getRankList] action in RankBoard widget.
  List<dynamic>? tabRankList;
  // Model for bookCOMP component.
  late BookCOMPModel bookCOMPModel;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;
  // State field(s) for libdrp widget.
  String? libdrpValue;
  FormFieldController<String>? libdrpValueController;
  // State field(s) for typedrp widget.
  String? typedrpValue;
  FormFieldController<String>? typedrpValueController;
  // State field(s) for userTypedrp widget.
  String? userTypedrpValue;
  FormFieldController<String>? userTypedrpValueController;
  // State field(s) for Switch widget.
  bool? switchValue1;
  // State field(s) for Switch widget.
  bool? switchValue2;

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

  final _usCacheManager = StreamRequestManager<UsersRecord>();
  Stream<UsersRecord> usCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<UsersRecord> Function() requestFn,
  }) =>
      _usCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearUsCacheCache() => _usCacheManager.clear();
  void clearUsCacheCacheKey(String? uniqueKey) =>
      _usCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    bookCOMPModel = createModel(context, () => BookCOMPModel());
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    usSearchFocusNode?.dispose();
    usSearchTextController?.dispose();

    tabController?.dispose();
    bookCOMPModel.dispose();
    loadingCOMPModel.dispose();

    /// Dispose query cache managers for this widget.

    clearLiCacheCache();

    clearUsCacheCache();
  }
}
