import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/index.dart';
import 'audio_page_widget.dart' show AudioPageWidget;
import 'package:flutter/material.dart';

class AudioPageModel extends FlutterFlowModel<AudioPageWidget> {
  ///  Local state fields for this page.

  bool isLoading = false;

  String? pdfFile;

  bool? fetching = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in audioPage widget.
  MaterialRecord? maDetails;
  // Stores action output result for [Custom Action - pdfTotext] action in Container widget.
  String? pdf;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel1;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel2;

  @override
  void initState(BuildContext context) {
    loadingCOMPModel1 = createModel(context, () => LoadingCOMPModel());
    loadingCOMPModel2 = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    loadingCOMPModel1.dispose();
    loadingCOMPModel2.dispose();
  }
}
