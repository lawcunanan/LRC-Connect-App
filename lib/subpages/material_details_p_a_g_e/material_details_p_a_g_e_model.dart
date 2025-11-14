import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/index.dart';
import 'material_details_p_a_g_e_widget.dart' show MaterialDetailsPAGEWidget;
import 'package:flutter/material.dart';

class MaterialDetailsPAGEModel
    extends FlutterFlowModel<MaterialDetailsPAGEWidget> {
  ///  Local state fields for this page.

  bool isLoading = false;

  bool? seeAll = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in materialDetailsPAGE widget.
  MaterialRecord? maDetails;
  // Stores action output result for [Custom Action - getMaterialDetails] action in materialDetailsPAGE widget.
  dynamic maSections;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;

  @override
  void initState(BuildContext context) {
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    loadingCOMPModel.dispose();
  }
}
