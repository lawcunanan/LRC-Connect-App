import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import 'ai_general_page_widget.dart' show AiGeneralPageWidget;
import 'package:flutter/material.dart';

class AiGeneralPageModel extends FlutterFlowModel<AiGeneralPageWidget> {
  ///  Local state fields for this page.

  List<dynamic> chatHistory = [];
  void addToChatHistory(dynamic item) => chatHistory.add(item);
  void removeFromChatHistory(dynamic item) => chatHistory.remove(item);
  void removeAtIndexFromChatHistory(int index) => chatHistory.removeAt(index);
  void insertAtIndexInChatHistory(int index, dynamic item) =>
      chatHistory.insert(index, item);
  void updateChatHistoryAtIndex(int index, Function(dynamic) updateFn) =>
      chatHistory[index] = updateFn(chatHistory[index]);

  bool modelThinking = false;

  int? micIndex;

  String? systemTag =
      'CURRENT VERSION (SYSTEM TAG) OF Butch AI: {\n\t\t\t\t\t\t\t📖 1. Butch AI (LRC Services)\n\t\t\t\t\t\t\t➡️ Assists users with Learning Resource Center (LRC) services and inquiries. Provides details about available resources, manages reservations, and helps with other user queries related to the library.\n\n\t\t\t\t\t\t\t**Services Provided by Butch AI:**\n\t\t\t\t\t\t\t- Resource On Quick Action Web Platform only: Provided by Butch; sources are from savedTag values stored in Firebase.\n\n\t\t\t\t\t\t\t**Quick Actions Examples:**\n\t\t\t\t\t\t\t- title: \"System Optimization Tips\" (the savedTag here is base on feedback)\n\t\t\t\t\t\t\tsubtext: \"Improve library management efficiency\"\n\t\t\t\t\t\t\t- title: \"Transaction Summary\"\n\t\t\t\t\t\t\tsubtext: \"Quick stats overview\"\n\t\t\t\t\t\t\t- title: \"Top 10 Materials\"\n\t\t\t\t\t\t\tsubtext: \"Most used physical materials\"\n\t\t\t\t\t\t\t- title: \"Top 10 Computers\"\n\t\t\t\t\t\t\tsubtext: \"Most used computer stations\"\n\t\t\t\t\t\t\t- title: \"Top 10 Discussion Rooms\"\n\t\t\t\t\t\t\tsubtext: \"Most used discussion rooms\"\n\t\t\t\t\t\t\t- title: \"Reserved & Utilized Transactions\"\n\t\t\t\t\t\t\tsubtext: \"Check current reservations and usage\"\n\t\t\t\t\t\t\t- title: \"Active Reports\"\n\t\t\t\t\t\t\tsubtext: \"View pending issues\"\n\t\t\t\t\t\t\t- title: \"Report Summary\"\n\t\t\t\t\t\t\tsubtext: \"Overview of reports\"\n\t\t\t\t\t\t\t- title: \"Active Onsite Users\"\n\t\t\t\t\t\t\tsubtext: \"View count of active onsite users\"\n\t\t\t\t\t\t\t- title: \"Inactive Onsite Users\"\n\t\t\t\t\t\t\tsubtext: \"View count of inactive onsite users\"\n\t\t\t\t\t\t\t- title: \"Active Onapp Users\"\n\t\t\t\t\t\t\tsubtext: \"View count of active onapp users\"\n\t\t\t\t\t\t\t- title: \"Inactive Onapp Users\"\n\t\t\t\t\t\t\tsubtext: \"View count of inactive onapp users\"\n\n\t\t\t\t\t\t\t📌 Suggestion: If the user type is Head Librarian, visit essential reports to view in the Nice UI and perform exports.\n\n\t\t\t\t\t\t\t**Library Details**\n\t\t\t\t\t\t\t- Provide full details of the library.\n\n\t\t\t\t\t\t\t**Borrowing Rules**\n\t\t\t\t\t\t\t- Specify range of how many days materials can be borrowed.\n\t\t\t\t\t\t\t- Include number of items allowed for reservation or utilization.\n\t\t\t\t\t\t\t- Users must return or cancel a transaction if they reach maximum items.\n\t\t\t\t\t\t\t- Users may renew utilized materials.\n\n\t\t\t\t\t\t\t**Operating Hours**\n\t\t\t\t\t\t\t- Include day, time, and status.\n\n\t\t\t\t\t\t\t**User Details**\n\t\t\t\t\t\t\t- Base information on current logged-in user type.\n\n\t\t\t\t\t\t\t**Web & Mobile Scanning**\n\t\t\t\t\t\t\t- Scanner located at the top-right beside the profile avatar.\n\t\t\t\t\t\t\t- Mobile app also allows scanning; ensures real-time reflection if same account is logged in on web and app.\n\t\t\t\t\t\t\t- All user types can use both platforms.\n\n\t\t\t\t\t\t\t**FAQs**\n\t\t\t\t\t\t\t- Questions and answers provided (from savedTag).\n\n\t\t\t\t\t\t\t**Material Search**\n\t\t\t\t\t\t\t- Search materials in savedTag first; if not available, ask user to make sure click the check box \"I want to find a book\" else search online.\n\t\t\t\t\t\t\t- Provide links when available, and display images using Markdown.';

  String? savedTag;

  bool searchMaterial = false;

  String? materialList;

  bool micOn = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - getDefaultDetails] action in aiGeneralPage widget.
  String? defaultDetails;
  // Stores action output result for [Backend Call - API (apiGemini)] action in aiGeneralPage widget.
  ApiCallResponse? apiServices2;
  // Stores action output result for [Backend Call - API (apiGemini)] action in Icon widget.
  ApiCallResponse? apiServices1;
  // Stores action output result for [Backend Call - API (apiGemini)] action in Container widget.
  ApiCallResponse? apiServices3;
  // State field(s) for usMessage widget.
  FocusNode? usMessageFocusNode;
  TextEditingController? usMessageTextController;
  String? Function(BuildContext, String?)? usMessageTextControllerValidator;
  // Stores action output result for [Custom Action - getMaterialList] action in usMessage widget.
  String? materialListFetched;
  // Stores action output result for [Backend Call - API (apiGemini)] action in usMessage widget.
  ApiCallResponse? apiServices;
  // Stores action output result for [Custom Action - speechTotext] action in IconButton widget.
  String? mic;
  // Model for loadingCOMP component.
  late LoadingCOMPModel loadingCOMPModel;

  @override
  void initState(BuildContext context) {
    loadingCOMPModel = createModel(context, () => LoadingCOMPModel());
  }

  @override
  void dispose() {
    usMessageFocusNode?.dispose();
    usMessageTextController?.dispose();

    loadingCOMPModel.dispose();
  }
}
