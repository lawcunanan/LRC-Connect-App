import '/flutter_flow/flutter_flow_util.dart';
import 'cancel_c_o_m_p_widget.dart' show CancelCOMPWidget;
import 'package:flutter/material.dart';

class CancelCOMPModel extends FlutterFlowModel<CancelCOMPWidget> {
  ///  Local state fields for this component.

  List<String> reasonList = [];
  void addToReasonList(String item) => reasonList.add(item);
  void removeFromReasonList(String item) => reasonList.remove(item);
  void removeAtIndexFromReasonList(int index) => reasonList.removeAt(index);
  void insertAtIndexInReasonList(int index, String item) =>
      reasonList.insert(index, item);
  void updateReasonListAtIndex(int index, Function(String) updateFn) =>
      reasonList[index] = updateFn(reasonList[index]);

  List<String> patronList = [
    'I no longer need the resource',
    'I made the reservation by mistake',
    'The schedule doesn\'t work for me',
    'I found another resource instead',
    'The resource is not available or broken',
    'I’m having a personal/emergency issue',
    'I want to cancel for other reasons'
  ];
  void addToPatronList(String item) => patronList.add(item);
  void removeFromPatronList(String item) => patronList.remove(item);
  void removeAtIndexFromPatronList(int index) => patronList.removeAt(index);
  void insertAtIndexInPatronList(int index, String item) =>
      patronList.insert(index, item);
  void updatePatronListAtIndex(int index, Function(String) updateFn) =>
      patronList[index] = updateFn(patronList[index]);

  List<String> personnelList = [
    'Patron requested cancellation',
    'Resource no longer needed',
    'Resource unavailable/damaged',
    'Scheduling conflict',
    'Duplicate reservation',
    'System error',
    'Policy violation'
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

  // State field(s) for reason widget.
  Map<String, bool> reasonValueMap = {};
  List<String> get reasonCheckedItems =>
      reasonValueMap.entries.where((e) => e.value).map((e) => e.key).toList();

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
