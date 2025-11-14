import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'congress_p_a_g_e_widget.dart' show CongressPAGEWidget;
import 'package:flutter/material.dart';

class CongressPAGEModel extends FlutterFlowModel<CongressPAGEWidget> {
  ///  Local state fields for this page.

  String? filterSearch = 'books';

  bool? filter = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for usSearch widget.
  FocusNode? usSearchFocusNode;
  TextEditingController? usSearchTextController;
  String? Function(BuildContext, String?)? usSearchTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usSearchFocusNode?.dispose();
    usSearchTextController?.dispose();
  }
}
