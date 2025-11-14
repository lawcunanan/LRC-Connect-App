import '/component/app_bar/app_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'superadmin_p_a_g_e_widget.dart' show SuperadminPAGEWidget;
import 'package:flutter/material.dart';

class SuperadminPAGEModel extends FlutterFlowModel<SuperadminPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for appBar component.
  late AppBarModel appBarModel;
  // State field(s) for Switch widget.
  bool? switchValue;

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
  }
}
