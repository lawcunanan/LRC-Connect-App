import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'signin_p_a_g_e_widget.dart' show SigninPAGEWidget;
import 'package:flutter/material.dart';

class SigninPAGEModel extends FlutterFlowModel<SigninPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for usEmail widget.
  FocusNode? usEmailFocusNode;
  TextEditingController? usEmailTextController;
  String? Function(BuildContext, String?)? usEmailTextControllerValidator;
  // State field(s) for usPassword widget.
  FocusNode? usPasswordFocusNode;
  TextEditingController? usPasswordTextController;
  late bool usPasswordVisibility;
  String? Function(BuildContext, String?)? usPasswordTextControllerValidator;

  @override
  void initState(BuildContext context) {
    usPasswordVisibility = false;
  }

  @override
  void dispose() {
    usEmailFocusNode?.dispose();
    usEmailTextController?.dispose();

    usPasswordFocusNode?.dispose();
    usPasswordTextController?.dispose();
  }
}
