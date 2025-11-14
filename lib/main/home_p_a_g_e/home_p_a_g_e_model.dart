import '/backend/backend.dart';
import '/component/app_bar/app_bar_widget.dart';
import '/component/bottom_navbar/bottom_navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'home_p_a_g_e_widget.dart' show HomePAGEWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class HomePAGEModel extends FlutterFlowModel<HomePAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for appBar component.
  late AppBarModel appBarModel;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, TransactionRecord>?
      listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  // Model for bottomNavbar component.
  late BottomNavbarModel bottomNavbarModel;

  /// Query cache managers for this widget.

  final _newCacheManager = StreamRequestManager<List<MaterialRecord>>();
  Stream<List<MaterialRecord>> newCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MaterialRecord>> Function() requestFn,
  }) =>
      _newCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearNewCacheCache() => _newCacheManager.clear();
  void clearNewCacheCacheKey(String? uniqueKey) =>
      _newCacheManager.clearRequest(uniqueKey);

  final _activeReservedManager =
      StreamRequestManager<List<TransactionRecord>>();
  Stream<List<TransactionRecord>> activeReserved({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<TransactionRecord>> Function() requestFn,
  }) =>
      _activeReservedManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearActiveReservedCache() => _activeReservedManager.clear();
  void clearActiveReservedCacheKey(String? uniqueKey) =>
      _activeReservedManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    bottomNavbarModel = createModel(context, () => BottomNavbarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();

    bottomNavbarModel.dispose();

    /// Dispose query cache managers for this widget.

    clearNewCacheCache();

    clearActiveReservedCache();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, TransactionRecord> setListViewController(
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

  PagingController<DocumentSnapshot?, TransactionRecord>
      _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, TransactionRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryTransactionRecordPage(
          queryBuilder: (_) => listViewPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions,
          controller: controller,
          pageSize: 10,
          isStream: true,
        ),
      );
  }
}
