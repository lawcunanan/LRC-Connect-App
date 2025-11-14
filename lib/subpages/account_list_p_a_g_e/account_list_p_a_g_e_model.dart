import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/index.dart';
import 'account_list_p_a_g_e_widget.dart' show AccountListPAGEWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class AccountListPAGEModel extends FlutterFlowModel<AccountListPAGEWidget> {
  ///  Local state fields for this page.

  String? search;

  String? type = 'Patron';

  String? usType;

  DocumentReference? liReference;

  String? status = 'Active';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in accountListPAGE widget.
  List<LibraryRecord>? libraryList;
  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, UsersRecord>? listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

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
  // State field(s) for userTypedrp1 widget.
  String? userTypedrp1Value;
  FormFieldController<String>? userTypedrp1ValueController;

  @override
  void initState(BuildContext context) {
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();

    loadingCOMPModel.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, UsersRecord> setListViewController(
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

  PagingController<DocumentSnapshot?, UsersRecord> _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, UsersRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryUsersRecordPage(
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
