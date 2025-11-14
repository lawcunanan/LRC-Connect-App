import '/backend/backend.dart';
import '/component/alert_c_o_m_p/alert_c_o_m_p_widget.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import 'reservation_p_a_g_e_widget.dart' show ReservationPAGEWidget;
import 'package:flutter/material.dart';

class ReservationPAGEModel extends FlutterFlowModel<ReservationPAGEWidget> {
  ///  Local state fields for this page.

  DateTime? selectedDate;

  DateTime? dueDate;

  DateTime? startTime;

  DateTime? endTime;

  List<String> formatList = [];
  void addToFormatList(String item) => formatList.add(item);
  void removeFromFormatList(String item) => formatList.remove(item);
  void removeAtIndexFromFormatList(int index) => formatList.removeAt(index);
  void insertAtIndexInFormatList(int index, String item) =>
      formatList.insert(index, item);
  void updateFormatListAtIndex(int index, Function(String) updateFn) =>
      formatList[index] = updateFn(formatList[index]);

  bool? roomUse = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in reservationPAGE widget.
  LibraryRecord? liDetails;
  // Stores action output result for [Firestore Query - Query a collection] action in reservationPAGE widget.
  int? ctrTransaction;
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // Stores action output result for [Custom Action - checkDate] action in Calendar widget.
  bool? checkDate;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // Stores action output result for [Custom Action - checkDate] action in Text widget.
  bool? checkStartTime;
  DateTime? datePicked3;
  // Stores action output result for [Custom Action - checkDate] action in Text widget.
  bool? checkEndTime;
  // Stores action output result for [Custom Action - checkMinMax] action in Text widget.
  bool? checkMinMax;
  // State field(s) for Switch widget.
  bool? switchValue;
  // State field(s) for format widget.
  FormFieldController<String>? formatValueController;
  // Model for alertCOMP component.
  late AlertCOMPModel alertCOMPModel;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
    alertCOMPModel = createModel(context, () => AlertCOMPModel());
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    alertCOMPModel.dispose();
    loadingCOMPModel.dispose();
  }

  /// Additional helper methods.
  String? get formatValue => formatValueController?.value;
}
