import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'entry_qr_c_o_m_p_widget.dart' show EntryQrCOMPWidget;
import 'package:flutter/material.dart';

class EntryQrCOMPModel extends FlutterFlowModel<EntryQrCOMPWidget> {
  ///  Local state fields for this component.

  bool manual = false;

  DocumentReference? usReferenceFound;

  DocumentReference? liReferenceFound;

  ///  State fields for stateful widgets in this component.

  var scanValue = '';
  // Stores action output result for [Custom Action - secureText] action in Container widget.
  String? secureLib;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  LibraryRecord? liReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  UsersRecord? usReference;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  LogsRecord? logsFound;
  // Stores action output result for [Backend Call - Read Document] action in Container widget.
  UsersRecord? usDetails;
  // State field(s) for usCode widget.
  FocusNode? usCodeFocusNode;
  TextEditingController? usCodeTextController;
  String? Function(BuildContext, String?)? usCodeTextControllerValidator;
  // Stores action output result for [Custom Action - secureText] action in usCode widget.
  String? secureLib1;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  LibraryRecord? liReferenceManual;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  UsersRecord? usReferenceManual;
  // Stores action output result for [Firestore Query - Query a collection] action in usCode widget.
  LogsRecord? logsManual;
  // Stores action output result for [Backend Call - Read Document] action in usCode widget.
  UsersRecord? usDetails1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usCodeFocusNode?.dispose();
    usCodeTextController?.dispose();
  }
}
