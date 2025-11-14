import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'computer_details_p_a_g_e_widget.dart' show ComputerDetailsPAGEWidget;
import 'package:flutter/material.dart';

class ComputerDetailsPAGEModel
    extends FlutterFlowModel<ComputerDetailsPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  /// Query cache managers for this widget.

  final _computerCacheManager = StreamRequestManager<LibraryRecord>();
  Stream<LibraryRecord> computerCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<LibraryRecord> Function() requestFn,
  }) =>
      _computerCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearComputerCacheCache() => _computerCacheManager.clear();
  void clearComputerCacheCacheKey(String? uniqueKey) =>
      _computerCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearComputerCacheCache();
  }
}
