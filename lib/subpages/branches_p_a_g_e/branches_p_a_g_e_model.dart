import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'branches_p_a_g_e_widget.dart' show BranchesPAGEWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class BranchesPAGEModel extends FlutterFlowModel<BranchesPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, LibraryRecord>? listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  /// Query cache managers for this widget.

  final _countCacheManager = FutureRequestManager<int>();
  Future<int> countCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<int> Function() requestFn,
  }) =>
      _countCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCountCacheCache() => _countCacheManager.clear();
  void clearCountCacheCacheKey(String? uniqueKey) =>
      _countCacheManager.clearRequest(uniqueKey);

  final _branchesCacheManager = StreamRequestManager<List<MaterialRecord>>();
  Stream<List<MaterialRecord>> branchesCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MaterialRecord>> Function() requestFn,
  }) =>
      _branchesCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBranchesCacheCache() => _branchesCacheManager.clear();
  void clearBranchesCacheCacheKey(String? uniqueKey) =>
      _branchesCacheManager.clearRequest(uniqueKey);

  final _libraryCacheManager = StreamRequestManager<List<LibraryRecord>>();
  Stream<List<LibraryRecord>> libraryCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<LibraryRecord>> Function() requestFn,
  }) =>
      _libraryCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLibraryCacheCache() => _libraryCacheManager.clear();
  void clearLibraryCacheCacheKey(String? uniqueKey) =>
      _libraryCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();

    /// Dispose query cache managers for this widget.

    clearCountCacheCache();

    clearBranchesCacheCache();

    clearLibraryCacheCache();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, LibraryRecord> setListViewController(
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

  PagingController<DocumentSnapshot?, LibraryRecord> _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, LibraryRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryLibraryRecordPage(
          queryBuilder: (_) => listViewPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions,
          controller: controller,
          pageSize: 5,
          isStream: true,
        ),
      );
  }
}
