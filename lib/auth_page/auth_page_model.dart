import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_page_widget.dart' show AuthPageWidget;
import 'package:flutter/material.dart';

class AuthPageModel extends FlutterFlowModel<AuthPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in authPage widget.
  LibraryRecord? liDetails;
  // Stores action output result for [Firestore Query - Query a collection] action in authPage widget.
  LogsRecord? loReference;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
