import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'discussion_details_p_a_g_e_widget.dart'
    show DiscussionDetailsPAGEWidget;
import 'package:flutter/material.dart';

class DiscussionDetailsPAGEModel
    extends FlutterFlowModel<DiscussionDetailsPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  /// Query cache managers for this widget.

  final _drCachecManager = StreamRequestManager<LibraryRecord>();
  Stream<LibraryRecord> drCachec({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<LibraryRecord> Function() requestFn,
  }) =>
      _drCachecManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDrCachecCache() => _drCachecManager.clear();
  void clearDrCachecCacheKey(String? uniqueKey) =>
      _drCachecManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();

    /// Dispose query cache managers for this widget.

    clearDrCachecCache();
  }
}
