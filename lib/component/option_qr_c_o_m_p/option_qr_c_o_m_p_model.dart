import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'option_qr_c_o_m_p_widget.dart' show OptionQrCOMPWidget;
import 'package:flutter/material.dart';

class OptionQrCOMPModel extends FlutterFlowModel<OptionQrCOMPWidget> {
  ///  Local state fields for this component.

  bool manual = false;

  ///  State fields for stateful widgets in this component.

  var scanValue = '';
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  MaterialRecord? maReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  DiscussionroomsRecord? drReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  ComputersRecord? coReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  ShelvesRecord? shReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  TransactionRecord? trReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  UsersRecord? usReference;
  // State field(s) for usCode widget.
  FocusNode? usCodeFocusNode;
  TextEditingController? usCodeTextController;
  String? Function(BuildContext, String?)? usCodeTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  MaterialRecord? maReferenceInput;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  DiscussionroomsRecord? drReferenceInput;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  ComputersRecord? coReferenceInput;
  // Stores action output result for [Backend Call - Create Document] action in usCode widget.
  ScannerRecord? active;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  ShelvesRecord? shReferenceInput;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  TransactionRecord? trReferenceInput;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  UsersRecord? usReferenceInput;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usCodeFocusNode?.dispose();
    usCodeTextController?.dispose();
  }
}
