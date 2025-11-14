import '/backend/backend.dart';
import '/component/alert_c_o_m_p/alert_c_o_m_p_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'resources_p_a_g_e_widget.dart' show ResourcesPAGEWidget;
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ResourcesPAGEModel extends FlutterFlowModel<ResourcesPAGEWidget> {
  ///  Local state fields for this page.

  bool filter = false;

  String? drStatus;

  String? coStatus;

  String? drSearch;

  String? coSearch;

  List<String> statusList = ['Active', 'Inactive'];
  void addToStatusList(String item) => statusList.add(item);
  void removeFromStatusList(String item) => statusList.remove(item);
  void removeAtIndexFromStatusList(int index) => statusList.removeAt(index);
  void insertAtIndexInStatusList(int index, String item) =>
      statusList.insert(index, item);
  void updateStatusListAtIndex(int index, Function(String) updateFn) =>
      statusList[index] = updateFn(statusList[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for usSearch widget.
  FocusNode? usSearchFocusNode;
  TextEditingController? usSearchTextController;
  String? Function(BuildContext, String?)? usSearchTextControllerValidator;
  // State field(s) for SwipeableStack widget.
  late CardSwiperController swipeableStackController;
  // Model for alertCOMP component.
  late AlertCOMPModel alertCOMPModel1;
  // State field(s) for uSearch widget.
  FocusNode? uSearchFocusNode;
  TextEditingController? uSearchTextController;
  String? Function(BuildContext, String?)? uSearchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, DiscussionroomsRecord>?
      listViewPagingController1;
  Query? listViewPagingQuery1;
  List<StreamSubscription?> listViewStreamSubscriptions1 = [];

  // Model for alertCOMP component.
  late AlertCOMPModel alertCOMPModel2;
  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, ComputersRecord>?
      listViewPagingController2;
  Query? listViewPagingQuery2;
  List<StreamSubscription?> listViewStreamSubscriptions2 = [];

  // Model for alertCOMP component.
  late AlertCOMPModel alertCOMPModel3;

  /// Query cache managers for this widget.

  final _computerCacheManager = StreamRequestManager<List<ComputersRecord>>();
  Stream<List<ComputersRecord>> computerCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ComputersRecord>> Function() requestFn,
  }) =>
      _computerCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearComputerCacheCache() => _computerCacheManager.clear();
  void clearComputerCacheCacheKey(String? uniqueKey) =>
      _computerCacheManager.clearRequest(uniqueKey);

  final _drCacheManager = StreamRequestManager<List<DiscussionroomsRecord>>();
  Stream<List<DiscussionroomsRecord>> drCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<DiscussionroomsRecord>> Function() requestFn,
  }) =>
      _drCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDrCacheCache() => _drCacheManager.clear();
  void clearDrCacheCacheKey(String? uniqueKey) =>
      _drCacheManager.clearRequest(uniqueKey);

  final _materialsManager = StreamRequestManager<List<MaterialRecord>>();
  Stream<List<MaterialRecord>> materials({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MaterialRecord>> Function() requestFn,
  }) =>
      _materialsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMaterialsCache() => _materialsManager.clear();
  void clearMaterialsCacheKey(String? uniqueKey) =>
      _materialsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    swipeableStackController = CardSwiperController();
    alertCOMPModel1 = createModel(context, () => AlertCOMPModel());
    alertCOMPModel2 = createModel(context, () => AlertCOMPModel());
    alertCOMPModel3 = createModel(context, () => AlertCOMPModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    usSearchFocusNode?.dispose();
    usSearchTextController?.dispose();

    alertCOMPModel1.dispose();
    uSearchFocusNode?.dispose();
    uSearchTextController?.dispose();

    listViewStreamSubscriptions1.forEach((s) => s?.cancel());
    listViewPagingController1?.dispose();

    alertCOMPModel2.dispose();
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    listViewStreamSubscriptions2.forEach((s) => s?.cancel());
    listViewPagingController2?.dispose();

    alertCOMPModel3.dispose();

    /// Dispose query cache managers for this widget.

    clearComputerCacheCache();

    clearDrCacheCache();

    clearMaterialsCache();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, DiscussionroomsRecord>
      setListViewController1(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController1 ??= _createListViewController1(query, parent);
    if (listViewPagingQuery1 != query) {
      listViewPagingQuery1 = query;
      listViewPagingController1?.refresh();
    }
    return listViewPagingController1!;
  }

  PagingController<DocumentSnapshot?, DiscussionroomsRecord>
      _createListViewController1(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, DiscussionroomsRecord>(
            firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryDiscussionroomsRecordPage(
          queryBuilder: (_) => listViewPagingQuery1 ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions1,
          controller: controller,
          pageSize: 5,
          isStream: true,
        ),
      );
  }

  PagingController<DocumentSnapshot?, ComputersRecord> setListViewController2(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController2 ??= _createListViewController2(query, parent);
    if (listViewPagingQuery2 != query) {
      listViewPagingQuery2 = query;
      listViewPagingController2?.refresh();
    }
    return listViewPagingController2!;
  }

  PagingController<DocumentSnapshot?, ComputersRecord>
      _createListViewController2(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, ComputersRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryComputersRecordPage(
          queryBuilder: (_) => listViewPagingQuery2 ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions2,
          controller: controller,
          pageSize: 5,
          isStream: true,
        ),
      );
  }
}
