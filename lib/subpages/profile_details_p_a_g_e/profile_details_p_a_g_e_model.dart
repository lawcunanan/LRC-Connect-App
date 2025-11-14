import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_details_p_a_g_e_widget.dart' show ProfileDetailsPAGEWidget;
import 'package:flutter/material.dart';

class ProfileDetailsPAGEModel
    extends FlutterFlowModel<ProfileDetailsPAGEWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Tab widget.
  TabController? tabController;
  int get tabCurrentIndex => tabController != null ? tabController!.index : 0;
  int get tabPreviousIndex =>
      tabController != null ? tabController!.previousIndex : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabController?.dispose();
  }
}
