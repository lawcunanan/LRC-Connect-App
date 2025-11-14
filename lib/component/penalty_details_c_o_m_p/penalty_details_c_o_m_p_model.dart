import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'penalty_details_c_o_m_p_widget.dart' show PenaltyDetailsCOMPWidget;
import 'package:flutter/material.dart';

class PenaltyDetailsCOMPModel
    extends FlutterFlowModel<PenaltyDetailsCOMPWidget> {
  /// Query cache managers for this widget.

  final _drCacheManager = FutureRequestManager<DiscussionroomsRecord>();
  Future<DiscussionroomsRecord> drCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<DiscussionroomsRecord> Function() requestFn,
  }) =>
      _drCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDrCacheCache() => _drCacheManager.clear();
  void clearDrCacheCacheKey(String? uniqueKey) =>
      _drCacheManager.clearRequest(uniqueKey);

  final _computerCacheManager = FutureRequestManager<ComputersRecord>();
  Future<ComputersRecord> computerCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ComputersRecord> Function() requestFn,
  }) =>
      _computerCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearComputerCacheCache() => _computerCacheManager.clear();
  void clearComputerCacheCacheKey(String? uniqueKey) =>
      _computerCacheManager.clearRequest(uniqueKey);

  final _maCacheManager = FutureRequestManager<MaterialRecord>();
  Future<MaterialRecord> maCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<MaterialRecord> Function() requestFn,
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
