import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'feedback_p_a_g_e_widget.dart' show FeedbackPAGEWidget;
import 'package:flutter/material.dart';

class FeedbackPAGEModel extends FlutterFlowModel<FeedbackPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for type widget.
  String? typeValue;
  FormFieldController<String>? typeValueController;
  // State field(s) for feedback widget.
  FocusNode? feedbackFocusNode;
  TextEditingController? feedbackTextController;
  String? Function(BuildContext, String?)? feedbackTextControllerValidator;
  String? _feedbackTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Feedback is required';
    }

    return null;
  }

  bool isDataUploading_screenShot = false;
  FFUploadedFile uploadedLocalFile_screenShot =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadScreenShot = false;
  FFUploadedFile uploadedLocalFile_uploadScreenShot =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadScreenShot = '';

  // Stores action output result for [Backend Call - Create Document] action in btnSignin widget.
  FeedbackRecord? submitFeedback;

  @override
  void initState(BuildContext context) {
    feedbackTextControllerValidator = _feedbackTextControllerValidator;
  }

  @override
  void dispose() {
    feedbackFocusNode?.dispose();
    feedbackTextController?.dispose();
  }
}
