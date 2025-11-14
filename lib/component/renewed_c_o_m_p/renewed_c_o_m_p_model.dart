import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'renewed_c_o_m_p_widget.dart' show RenewedCOMPWidget;
import 'package:flutter/material.dart';

class RenewedCOMPModel extends FlutterFlowModel<RenewedCOMPWidget> {
  ///  Local state fields for this component.

  DateTime? renewedDate;

  ///  State fields for stateful widgets in this component.

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // Stores action output result for [Custom Action - checkDate] action in Calendar widget.
  bool? checkDate;

  /// Query cache managers for this widget.

  final _liCacheManager = StreamRequestManager<LibraryRecord>();
  Stream<LibraryRecord> liCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<LibraryRecord> Function() requestFn,
  }) =>
      _liCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLiCacheCache() => _liCacheManager.clear();
  void clearLiCacheCacheKey(String? uniqueKey) =>
      _liCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearLiCacheCache();
  }
}
