import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'library_page_widget.dart' show LibraryPageWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class LibraryPageModel extends FlutterFlowModel<LibraryPageWidget> {
  ///  Local state fields for this page.

  String status = 'Active';

  String? search;

  bool? filter = false;

  List<String> statusList = ['Active', 'Inactive'];
  void addToStatusList(String item) => statusList.add(item);
  void removeFromStatusList(String item) => statusList.remove(item);
  void removeAtIndexFromStatusList(int index) => statusList.removeAt(index);
  void insertAtIndexInStatusList(int index, String item) =>
      statusList.insert(index, item);
  void updateStatusListAtIndex(int index, Function(String) updateFn) =>
      statusList[index] = updateFn(statusList[index]);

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

  final _libraryManager = StreamRequestManager<List<LibraryRecord>>();
  Stream<List<LibraryRecord>> library({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<LibraryRecord>> Function() requestFn,
  }) =>
      _libraryManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLibraryCache() => _libraryManager.clear();
  void clearLibraryCacheKey(String? uniqueKey) =>
      _libraryManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();

    /// Dispose query cache managers for this widget.

    clearLibraryCache();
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
