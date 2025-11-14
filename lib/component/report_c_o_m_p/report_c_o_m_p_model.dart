import '/flutter_flow/flutter_flow_util.dart';
import 'report_c_o_m_p_widget.dart' show ReportCOMPWidget;
import 'package:flutter/material.dart';

class ReportCOMPModel extends FlutterFlowModel<ReportCOMPWidget> {
  ///  Local state fields for this component.

  List<String> reasonList = [];
  void addToReasonList(String item) => reasonList.add(item);
  void removeFromReasonList(String item) => reasonList.remove(item);
  void removeAtIndexFromReasonList(int index) => reasonList.removeAt(index);
  void insertAtIndexInReasonList(int index, String item) =>
      reasonList.insert(index, item);
  void updateReasonListAtIndex(int index, Function(String) updateFn) =>
      reasonList[index] = updateFn(reasonList[index]);

  List<String> personnelList = [
    'Physical damage (torn pages, broken binding)',
    'Water damage or stains',
    'Missing pages or components',
    'Writing or markings inside',
    'Cover damage or detachment',
    'Disc/CD scratches or cracks',
    'Hardware malfunction (for equipment)',
    'Software issues (for computers)',
    'Cleanliness issues',
    'Return the book because it’s overdue'
  ];
  void addToPersonnelList(String item) => personnelList.add(item);
  void removeFromPersonnelList(String item) => personnelList.remove(item);
  void removeAtIndexFromPersonnelList(int index) =>
      personnelList.removeAt(index);
  void insertAtIndexInPersonnelList(int index, String item) =>
      personnelList.insert(index, item);
  void updatePersonnelListAtIndex(int index, Function(String) updateFn) =>
      personnelList[index] = updateFn(personnelList[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for li_reason1 widget.
  Map<String, bool> liReason1ValueMap = {};
  List<String> get liReason1CheckedItems => liReason1ValueMap.entries
      .where((e) => e.value)
      .map((e) => e.key)
      .toList();

  // State field(s) for li_otherreason widget.
  FocusNode? liOtherreasonFocusNode;
  TextEditingController? liOtherreasonTextController;
  String? Function(BuildContext, String?)? liOtherreasonTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    liOtherreasonFocusNode?.dispose();
    liOtherreasonTextController?.dispose();
  }
}
