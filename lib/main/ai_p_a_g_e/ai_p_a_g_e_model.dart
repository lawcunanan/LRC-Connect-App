import '/backend/backend.dart';
import '/component/app_bar/app_bar_widget.dart';
import '/component/bottom_navbar/bottom_navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'ai_p_a_g_e_widget.dart' show AiPAGEWidget;
import 'package:flutter/material.dart';

class AiPAGEModel extends FlutterFlowModel<AiPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for appBar component.
  late AppBarModel appBarModel;
  // Model for bottomNavbar component.
  late BottomNavbarModel bottomNavbarModel;

  /// Query cache managers for this widget.

  final _faqsCacheManager = StreamRequestManager<List<FaqsRecord>>();
  Stream<List<FaqsRecord>> faqsCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<FaqsRecord>> Function() requestFn,
  }) =>
      _faqsCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearFaqsCacheCache() => _faqsCacheManager.clear();
  void clearFaqsCacheCacheKey(String? uniqueKey) =>
      _faqsCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    bottomNavbarModel = createModel(context, () => BottomNavbarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    bottomNavbarModel.dispose();

    /// Dispose query cache managers for this widget.

    clearFaqsCacheCache();
  }
}
