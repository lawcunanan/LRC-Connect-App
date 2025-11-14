import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'materialslist_p_a_g_e_widget.dart' show MaterialslistPAGEWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class MaterialslistPAGEModel extends FlutterFlowModel<MaterialslistPAGEWidget> {
  ///  Local state fields for this page.

  String? search;

  List<DocumentReference> liReference = [];
  void addToLiReference(DocumentReference item) => liReference.add(item);
  void removeFromLiReference(DocumentReference item) =>
      liReference.remove(item);
  void removeAtIndexFromLiReference(int index) => liReference.removeAt(index);
  void insertAtIndexInLiReference(int index, DocumentReference item) =>
      liReference.insert(index, item);
  void updateLiReferenceAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      liReference[index] = updateFn(liReference[index]);

  DocumentReference? mtReference;

  DocumentReference? caReference;

  DocumentReference? shReference;

  String? maFormat;

  String? status = 'Active';

  String? shQr;

  DateTime? yearStart;

  DateTime? yearEnd;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, MaterialRecord>? listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  // State field(s) for libdrp widget.
  String? libdrpValue;
  FormFieldController<String>? libdrpValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in libdrp widget.
  List<ShelvesRecord>? shelfList;
  // Stores action output result for [Firestore Query - Query a collection] action in libdrp widget.
  List<MaterialTypeRecord>? materialTypeList;
  // Stores action output result for [Firestore Query - Query a collection] action in libdrp widget.
  List<CategoryRecord>? categoryList;
  // State field(s) for formatdrp widget.
  String? formatdrpValue;
  FormFieldController<String>? formatdrpValueController;
  // State field(s) for shelfdrp widget.
  String? shelfdrpValue;
  FormFieldController<String>? shelfdrpValueController;
  // State field(s) for materialdrp widget.
  String? materialdrpValue;
  FormFieldController<String>? materialdrpValueController;
  // State field(s) for categorydrp widget.
  String? categorydrpValue;
  FormFieldController<String>? categorydrpValueController;
  // State field(s) for yearStart widget.
  FocusNode? yearStartFocusNode;
  TextEditingController? yearStartTextController;
  String? Function(BuildContext, String?)? yearStartTextControllerValidator;
  // State field(s) for yearEnd widget.
  FocusNode? yearEndFocusNode;
  TextEditingController? yearEndTextController;
  String? Function(BuildContext, String?)? yearEndTextControllerValidator;
  // State field(s) for Switch widget.
  bool? switchValue;

  /// Query cache managers for this widget.

  final _matypeCacheManager = StreamRequestManager<MaterialTypeRecord>();
  Stream<MaterialTypeRecord> matypeCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<MaterialTypeRecord> Function() requestFn,
  }) =>
      _matypeCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMatypeCacheCache() => _matypeCacheManager.clear();
  void clearMatypeCacheCacheKey(String? uniqueKey) =>
      _matypeCacheManager.clearRequest(uniqueKey);

  final _caCacheManager = StreamRequestManager<CategoryRecord>();
  Stream<CategoryRecord> caCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<CategoryRecord> Function() requestFn,
  }) =>
      _caCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCaCacheCache() => _caCacheManager.clear();
  void clearCaCacheCacheKey(String? uniqueKey) =>
      _caCacheManager.clearRequest(uniqueKey);

  final _libraryCacheManager = StreamRequestManager<LibraryRecord>();
  Stream<LibraryRecord> libraryCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<LibraryRecord> Function() requestFn,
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

    yearStartFocusNode?.dispose();
    yearStartTextController?.dispose();

    yearEndFocusNode?.dispose();
    yearEndTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearMatypeCacheCache();

    clearCaCacheCache();

    clearLibraryCacheCache();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, MaterialRecord> setListViewController(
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

  PagingController<DocumentSnapshot?, MaterialRecord> _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, MaterialRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryMaterialRecordPage(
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
