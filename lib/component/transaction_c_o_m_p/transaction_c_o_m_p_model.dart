import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'transaction_c_o_m_p_widget.dart' show TransactionCOMPWidget;
import 'package:flutter/material.dart';

class TransactionCOMPModel extends FlutterFlowModel<TransactionCOMPWidget> {
  /// Query cache managers for this widget.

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

  final _computerCacheManager = StreamRequestManager<ComputersRecord>();
  Stream<ComputersRecord> computerCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ComputersRecord> Function() requestFn,
  }) =>
      _computerCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearComputerCacheCache() => _computerCacheManager.clear();
  void clearComputerCacheCacheKey(String? uniqueKey) =>
      _computerCacheManager.clearRequest(uniqueKey);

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

  final _libraryManager = StreamRequestManager<LibraryRecord>();
  Stream<LibraryRecord> library({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<LibraryRecord> Function() requestFn,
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
    /// Dispose query cache managers for this widget.

    clearDrCacheCache();

    clearComputerCacheCache();

    clearMaCacheCache();

    clearLibraryCache();
  }
}
