import '/backend/backend.dart';
import '/component/transaction_c_o_m_p/transaction_c_o_m_p_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'transaction_p_a_g_e_widget.dart' show TransactionPAGEWidget;
import 'package:flutter/material.dart';

class TransactionPAGEModel extends FlutterFlowModel<TransactionPAGEWidget> {
  ///  Local state fields for this page.

  String? search;

  DocumentReference? maReference;

  DocumentReference? drReference;

  DocumentReference? coReference;

  DocumentReference? liReference;

  String? format;

  String? resType;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for Tab widget.
  TabController? tabController;
  int get tabCurrentIndex => tabController != null ? tabController!.index : 0;
  int get tabPreviousIndex =>
      tabController != null ? tabController!.previousIndex : 0;

  // Models for transactionCOMP dynamic component.
  late FlutterFlowDynamicModels<TransactionCOMPModel> transactionCOMPModels1;
  // Models for transactionCOMP dynamic component.
  late FlutterFlowDynamicModels<TransactionCOMPModel> transactionCOMPModels2;
  // Models for transactionCOMP dynamic component.
  late FlutterFlowDynamicModels<TransactionCOMPModel> transactionCOMPModels3;
  // Models for transactionCOMP dynamic component.
  late FlutterFlowDynamicModels<TransactionCOMPModel> transactionCOMPModels4;
  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  // State field(s) for DropDown widget.
  String? dropDownValue3;
  FormFieldController<String>? dropDownValueController3;
  // State field(s) for DropDown widget.
  String? dropDownValue4;
  FormFieldController<String>? dropDownValueController4;
  // State field(s) for DropDown widget.
  String? dropDownValue5;
  FormFieldController<String>? dropDownValueController5;
  // State field(s) for DropDown widget.
  String? dropDownValue6;
  FormFieldController<String>? dropDownValueController6;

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

  final _maCachecManager = StreamRequestManager<List<MaterialRecord>>();
  Stream<List<MaterialRecord>> maCachec({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MaterialRecord>> Function() requestFn,
  }) =>
      _maCachecManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMaCachecCache() => _maCachecManager.clear();
  void clearMaCachecCacheKey(String? uniqueKey) =>
      _maCachecManager.clearRequest(uniqueKey);

  final _drCacaheManager = StreamRequestManager<List<DiscussionroomsRecord>>();
  Stream<List<DiscussionroomsRecord>> drCacahe({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<DiscussionroomsRecord>> Function() requestFn,
  }) =>
      _drCacaheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDrCacaheCache() => _drCacaheManager.clear();
  void clearDrCacaheCacheKey(String? uniqueKey) =>
      _drCacaheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    transactionCOMPModels1 =
        FlutterFlowDynamicModels(() => TransactionCOMPModel());
    transactionCOMPModels2 =
        FlutterFlowDynamicModels(() => TransactionCOMPModel());
    transactionCOMPModels3 =
        FlutterFlowDynamicModels(() => TransactionCOMPModel());
    transactionCOMPModels4 =
        FlutterFlowDynamicModels(() => TransactionCOMPModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    tabController?.dispose();
    transactionCOMPModels1.dispose();
    transactionCOMPModels2.dispose();
    transactionCOMPModels3.dispose();
    transactionCOMPModels4.dispose();

    /// Dispose query cache managers for this widget.

    clearLiCacheCache();

    clearMaCachecCache();

    clearDrCacaheCache();
  }
}
