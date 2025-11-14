import '/flutter_flow/flutter_flow_util.dart';
import 'reading_a_i_c_o_m_p_widget.dart' show ReadingAICOMPWidget;
import 'package:flutter/material.dart';

class ReadingAICOMPModel extends FlutterFlowModel<ReadingAICOMPWidget> {
  ///  Local state fields for this component.

  bool micOn = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usMessage widget.
  FocusNode? usMessageFocusNode;
  TextEditingController? usMessageTextController;
  String? Function(BuildContext, String?)? usMessageTextControllerValidator;
  String? _usMessageTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Send a message is required';
    }

    return null;
  }

  // Stores action output result for [Custom Action - speechTotext] action in IconButton widget.
  String? mic;

  @override
  void initState(BuildContext context) {
    usMessageTextControllerValidator = _usMessageTextControllerValidator;
  }

  @override
  void dispose() {
    usMessageFocusNode?.dispose();
    usMessageTextController?.dispose();
  }
}
