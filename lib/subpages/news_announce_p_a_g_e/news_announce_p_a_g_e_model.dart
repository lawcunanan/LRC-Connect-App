import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'news_announce_p_a_g_e_widget.dart' show NewsAnnouncePAGEWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class NewsAnnouncePAGEModel extends FlutterFlowModel<NewsAnnouncePAGEWidget> {
  ///  Local state fields for this page.

  List<String> category = [
    'All Category',
    'General',
    'Event',
    'Maintenance',
    'Policy Update',
    'Holliday'
  ];
  void addToCategory(String item) => category.add(item);
  void removeFromCategory(String item) => category.remove(item);
  void removeAtIndexFromCategory(int index) => category.removeAt(index);
  void insertAtIndexInCategory(int index, String item) =>
      category.insert(index, item);
  void updateCategoryAtIndex(int index, Function(String) updateFn) =>
      category[index] = updateFn(category[index]);

  String? fiCategory;

  bool filter = false;

  bool isNews = true;

  List<String> patrons = ['General', 'Patron'];
  void addToPatrons(String item) => patrons.add(item);
  void removeFromPatrons(String item) => patrons.remove(item);
  void removeAtIndexFromPatrons(int index) => patrons.removeAt(index);
  void insertAtIndexInPatrons(int index, String item) =>
      patrons.insert(index, item);
  void updatePatronsAtIndex(int index, Function(String) updateFn) =>
      patrons[index] = updateFn(patrons[index]);

  List<String> personnel = ['All Category', 'General', 'Patron', 'Personnel'];
  void addToPersonnel(String item) => personnel.add(item);
  void removeFromPersonnel(String item) => personnel.remove(item);
  void removeAtIndexFromPersonnel(int index) => personnel.removeAt(index);
  void insertAtIndexInPersonnel(int index, String item) =>
      personnel.insert(index, item);
  void updatePersonnelAtIndex(int index, Function(String) updateFn) =>
      personnel[index] = updateFn(personnel[index]);

  int? indexView;

  ///  State fields for stateful widgets in this page.

  // State field(s) for usSearch widget.
  FocusNode? usSearchFocusNode;
  TextEditingController? usSearchTextController;
  String? Function(BuildContext, String?)? usSearchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, NewsAnnouncementsRecord>?
      listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  /// Query cache managers for this widget.

  final _authorManager = StreamRequestManager<UsersRecord>();
  Stream<UsersRecord> author({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<UsersRecord> Function() requestFn,
  }) =>
      _authorManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearAuthorCache() => _authorManager.clear();
  void clearAuthorCacheKey(String? uniqueKey) =>
      _authorManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usSearchFocusNode?.dispose();
    usSearchTextController?.dispose();

    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();

    /// Dispose query cache managers for this widget.

    clearAuthorCache();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, NewsAnnouncementsRecord>
      setListViewController(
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

  PagingController<DocumentSnapshot?, NewsAnnouncementsRecord>
      _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, NewsAnnouncementsRecord>(
            firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryNewsAnnouncementsRecordPage(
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
