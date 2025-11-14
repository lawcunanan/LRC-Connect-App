import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'penalty_action_c_o_m_p_widget.dart' show PenaltyActionCOMPWidget;
import 'package:flutter/material.dart';

class PenaltyActionCOMPModel extends FlutterFlowModel<PenaltyActionCOMPWidget> {
  /// Query cache managers for this widget.

  final _perssonelManager = StreamRequestManager<UsersRecord>();
  Stream<UsersRecord> perssonel({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<UsersRecord> Function() requestFn,
  }) =>
      _perssonelManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearPerssonelCache() => _perssonelManager.clear();
  void clearPerssonelCacheKey(String? uniqueKey) =>
      _perssonelManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearPerssonelCache();
  }
}
