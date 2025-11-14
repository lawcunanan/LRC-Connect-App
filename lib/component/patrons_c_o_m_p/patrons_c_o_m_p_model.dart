import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'patrons_c_o_m_p_widget.dart' show PatronsCOMPWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PatronsCOMPModel extends FlutterFlowModel<PatronsCOMPWidget> {
  ///  Local state fields for this component.

  bool enabledFilter = false;

  List<String> patronType = [
    'Student',
    'Student Assistant',
    'Faculty',
    'Administrator'
  ];
  void addToPatronType(String item) => patronType.add(item);
  void removeFromPatronType(String item) => patronType.remove(item);
  void removeAtIndexFromPatronType(int index) => patronType.removeAt(index);
  void insertAtIndexInPatronType(int index, String item) =>
      patronType.insert(index, item);
  void updatePatronTypeAtIndex(int index, Function(String) updateFn) =>
      patronType[index] = updateFn(patronType[index]);

  String? filterType = '';

  String? search;

  ///  State fields for stateful widgets in this component.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, UsersRecord>? listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();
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
