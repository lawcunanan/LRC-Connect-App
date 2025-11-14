import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'reciept_p_a_g_e_widget.dart' show RecieptPAGEWidget;
import 'package:flutter/material.dart';

class RecieptPAGEModel extends FlutterFlowModel<RecieptPAGEWidget> {
  /// Query cache managers for this widget.

  final _maCacheManager = StreamRequestManager<MaterialRecord>();
  Stream<MaterialRecord> maCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<MaterialRecord> Function() requestFn,
  }) =>
      _maCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMaCacheCache() => _maCacheManager.clear();
  void clearMaCacheCacheKey(String? uniqueKey) =>
      _maCacheManager.clearRequest(uniqueKey);

  final _categoryCacheManager = StreamRequestManager<CategoryRecord>();
  Stream<CategoryRecord> categoryCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<CategoryRecord> Function() requestFn,
  }) =>
      _categoryCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCategoryCacheCache() => _categoryCacheManager.clear();
  void clearCategoryCacheCacheKey(String? uniqueKey) =>
      _categoryCacheManager.clearRequest(uniqueKey);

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

  final _drCacheManager = StreamRequestManager<DiscussionroomsRecord>();
  Stream<DiscussionroomsRecord> drCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<DiscussionroomsRecord> Function() requestFn,
  }) =>
      _drCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDrCacheCache() => _drCacheManager.clear();
  void clearDrCacheCacheKey(String? uniqueKey) =>
      _drCacheManager.clearRequest(uniqueKey);

  final _coCacheManager = StreamRequestManager<ComputersRecord>();
  Stream<ComputersRecord> coCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ComputersRecord> Function() requestFn,
  }) =>
      _coCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCoCacheCache() => _coCacheManager.clear();
  void clearCoCacheCacheKey(String? uniqueKey) =>
      _coCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearMaCacheCache();

    clearCategoryCacheCache();

    clearLibraryCacheCache();

    clearDrCacheCache();

    clearCoCacheCache();
  }
}
