import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'patron_summary_p_a_g_e_widget.dart' show PatronSummaryPAGEWidget;
import 'package:flutter/material.dart';

class PatronSummaryPAGEModel extends FlutterFlowModel<PatronSummaryPAGEWidget> {
  ///  Local state fields for this page.

  bool? modify = false;

  DocumentReference? liReference;

  bool penalty = false;

  bool sortTotal = true;

  String status = 'Active';

  List<dynamic> patronSummary = [];
  void addToPatronSummary(dynamic item) => patronSummary.add(item);
  void removeFromPatronSummary(dynamic item) => patronSummary.remove(item);
  void removeAtIndexFromPatronSummary(int index) =>
      patronSummary.removeAt(index);
  void insertAtIndexInPatronSummary(int index, dynamic item) =>
      patronSummary.insert(index, item);
  void updatePatronSummaryAtIndex(int index, Function(dynamic) updateFn) =>
      patronSummary[index] = updateFn(patronSummary[index]);

  bool isLoading = false;

  String? usType = 'All';

  DocumentReference? usLibrary;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - patronSummary] action in patronSummaryPAGE widget.
  List<dynamic>? loadSummary;
  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // Stores action output result for [Custom Action - patronSummary] action in Search widget.
  List<dynamic>? searchSummary;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;
  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // Stores action output result for [Custom Action - patronSummary] action in DropDown widget.
  List<dynamic>? libSummary;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  // Stores action output result for [Custom Action - patronSummary] action in DropDown widget.
  List<dynamic>? typeSummary;
  // State field(s) for Switch widget.
  bool? switchValue1;
  // Stores action output result for [Custom Action - patronSummary] action in Switch widget.
  List<dynamic>? statusSummary;
  // Stores action output result for [Custom Action - patronSummary] action in Switch widget.
  List<dynamic>? status2Summary;
  // State field(s) for Switch widget.
  bool? switchValue2;
  // Stores action output result for [Custom Action - patronSummary] action in Switch widget.
  List<dynamic>? sortSummary;
  // Stores action output result for [Custom Action - patronSummary] action in Switch widget.
  List<dynamic>? sort1Summary;
  // State field(s) for Switch widget.
  bool? switchValue3;
  // Stores action output result for [Custom Action - patronSummary] action in Switch widget.
  List<dynamic>? penaltySummary;
  // Stores action output result for [Custom Action - patronSummary] action in Switch widget.
  List<dynamic>? penal1tySummary;
  // Stores action output result for [Custom Action - patronSummary] action in Container widget.
  List<dynamic>? resetSummary;

  /// Query cache managers for this widget.

  final _liCacheManager = StreamRequestManager<List<LibraryRecord>>();
  Stream<List<LibraryRecord>> liCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<LibraryRecord>> Function() requestFn,
  }) =>
      _liCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearLiCacheCache() => _liCacheManager.clear();
  void clearLiCacheCacheKey(String? uniqueKey) =>
      _liCacheManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    loadingCOMPModel.dispose();

    /// Dispose query cache managers for this widget.

    clearLiCacheCache();
  }
}
