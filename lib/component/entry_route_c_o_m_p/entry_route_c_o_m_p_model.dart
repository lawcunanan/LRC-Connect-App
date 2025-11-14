import '/flutter_flow/flutter_flow_util.dart';
import 'entry_route_c_o_m_p_widget.dart' show EntryRouteCOMPWidget;
import 'package:flutter/material.dart';

class EntryRouteCOMPModel extends FlutterFlowModel<EntryRouteCOMPWidget> {
  ///  Local state fields for this component.

  List<String> reasonList = [];
  void addToReasonList(String item) => reasonList.add(item);
  void removeFromReasonList(String item) => reasonList.remove(item);
  void removeAtIndexFromReasonList(int index) => reasonList.removeAt(index);
  void insertAtIndexInReasonList(int index, String item) =>
      reasonList.insert(index, item);
  void updateReasonListAtIndex(int index, Function(String) updateFn) =>
      reasonList[index] = updateFn(reasonList[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
