import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import 'entry_page_widget.dart' show EntryPageWidget;
import 'package:flutter/material.dart';

class EntryPageModel extends FlutterFlowModel<EntryPageWidget> {
  ///  Local state fields for this page.

  bool? isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in entryPage widget.
  LibraryRecord? liDetails;
  // Stores action output result for [Backend Call - API (apiPolyline)] action in entryPage widget.
  ApiCallResponse? apiMap;
  // Stores action output result for [Backend Call - Read Document] action in IconButton widget.
  UsersRecord? usDetails;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;

  @override
  void initState(BuildContext context) {
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    loadingCOMPModel.dispose();
  }
}
