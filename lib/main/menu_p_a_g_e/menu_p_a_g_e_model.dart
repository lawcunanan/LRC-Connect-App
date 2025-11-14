import '/backend/backend.dart';
import '/component/bottom_navbar/bottom_navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'menu_p_a_g_e_widget.dart' show MenuPAGEWidget;
import 'package:flutter/material.dart';

class MenuPAGEModel extends FlutterFlowModel<MenuPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Switch widget.
  bool? switchValue;
  Color? colorPicked;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  LogsRecord? loReference;
  // Model for bottomNavbar component.
  late BottomNavbarModel bottomNavbarModel;

  @override
  void initState(BuildContext context) {
    bottomNavbarModel = createModel(context, () => BottomNavbarModel());
  }

  @override
  void dispose() {
    bottomNavbarModel.dispose();
  }
}
