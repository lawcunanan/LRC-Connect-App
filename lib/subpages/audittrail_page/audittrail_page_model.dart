import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/flutter_flow/request_manager.dart';

import 'audittrail_page_widget.dart' show AudittrailPageWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class AudittrailPageModel extends FlutterFlowModel<AudittrailPageWidget> {
  ///  Local state fields for this page.

  DocumentReference? liReference;

  String? search;

  String? usType = 'All Type';

  String? actionType;

  List<String> actionList = [
    'Create',
    'Read',
    'Update',
    'Delete',
    'Entry',
    'Exit',
    'Deactive',
    'Reset Password',
    'Reserved',
    'Utilized',
    'Completed',
    'Cancelled',
    'Report',
    'Print'
  ];
  void addToActionList(String item) => actionList.add(item);
  void removeFromActionList(String item) => actionList.remove(item);
  void removeAtIndexFromActionList(int index) => actionList.removeAt(index);
  void insertAtIndexInActionList(int index, String item) =>
      actionList.insert(index, item);
  void updateActionListAtIndex(int index, Function(String) updateFn) =>
      actionList[index] = updateFn(actionList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in audittrailPage widget.
  List<LibraryRecord>? libraryList;
  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, AudittrailRecord>?
      listViewPagingController;
  Query? listViewPagingQuery;

  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;
  // State field(s) for libdrp widget.
  String? libdrpValue;
  FormFieldController<String>? libdrpValueController;
  // State field(s) for actiondrp widget.
  String? actiondrpValue;
  FormFieldController<String>? actiondrpValueController;
  // State field(s) for userTypedrp widget.
  String? userTypedrpValue;
  FormFieldController<String>? userTypedrpValueController;

  /// Query cache managers for this widget.

  final _auditManager = StreamRequestManager<List<AudittrailRecord>>();
  Stream<List<AudittrailRecord>> audit({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<AudittrailRecord>> Function() requestFn,
  }) =>
      _auditManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearAuditCache() => _auditManager.clear();
  void clearAuditCacheKey(String? uniqueKey) =>
      _auditManager.clearRequest(uniqueKey);

  final _userCacheManager = FutureRequestManager<UsersRecord>();
  Future<UsersRecord> userCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<UsersRecord> Function() requestFn,
  }) =>
      _userCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearUserCacheCache() => _userCacheManager.clear();
  void clearUserCacheCacheKey(String? uniqueKey) =>
      _userCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    listViewPagingController?.dispose();

    loadingCOMPModel.dispose();

    /// Dispose query cache managers for this widget.

    clearAuditCache();

    clearUserCacheCache();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, AudittrailRecord> setListViewController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController ??= _createListViewController(query, parent);
    if (listViewPagingQuery != query) {
      listViewPagingQuery = query;
      listViewPagingController?.refresh();
    }
    return listViewPagingController!;
  }

  PagingController<DocumentSnapshot?, AudittrailRecord>
      _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, AudittrailRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryAudittrailRecordPage(
          queryBuilder: (_) => listViewPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          controller: controller,
          pageSize: 5,
          isStream: false,
        ),
      );
  }
}
