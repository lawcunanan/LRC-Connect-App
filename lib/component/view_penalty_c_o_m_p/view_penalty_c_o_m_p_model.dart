import '/component/penalty_details_c_o_m_p/penalty_details_c_o_m_p_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'view_penalty_c_o_m_p_widget.dart' show ViewPenaltyCOMPWidget;
import 'package:flutter/material.dart';

class ViewPenaltyCOMPModel extends FlutterFlowModel<ViewPenaltyCOMPWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Models for penaltyDetailsCOMP dynamic component.
  late FlutterFlowDynamicModels<PenaltyDetailsCOMPModel>
      penaltyDetailsCOMPModels1;
  // Models for penaltyDetailsCOMP dynamic component.
  late FlutterFlowDynamicModels<PenaltyDetailsCOMPModel>
      penaltyDetailsCOMPModels2;
  // Models for penaltyDetailsCOMP dynamic component.
  late FlutterFlowDynamicModels<PenaltyDetailsCOMPModel>
      penaltyDetailsCOMPModels3;

  @override
  void initState(BuildContext context) {
    penaltyDetailsCOMPModels1 =
        FlutterFlowDynamicModels(() => PenaltyDetailsCOMPModel());
    penaltyDetailsCOMPModels2 =
        FlutterFlowDynamicModels(() => PenaltyDetailsCOMPModel());
    penaltyDetailsCOMPModels3 =
        FlutterFlowDynamicModels(() => PenaltyDetailsCOMPModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    penaltyDetailsCOMPModels1.dispose();
    penaltyDetailsCOMPModels2.dispose();
    penaltyDetailsCOMPModels3.dispose();
  }
}
