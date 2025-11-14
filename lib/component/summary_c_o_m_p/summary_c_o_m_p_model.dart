import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'summary_c_o_m_p_widget.dart' show SummaryCOMPWidget;
import 'package:flutter/material.dart';

class SummaryCOMPModel extends FlutterFlowModel<SummaryCOMPWidget> {
  ///  Local state fields for this component.

  String? accessionNumber;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - affectedTransaction] action in summaryCOMP widget.
  dynamic affectedList;
  // State field(s) for accession widget.
  String? accessionValue;
  FormFieldController<String>? accessionValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in btnReserve widget.
  int? ctrTransaction;
  // Stores action output result for [Custom Action - insertTransaction] action in btnReserve widget.
  String? insert;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
