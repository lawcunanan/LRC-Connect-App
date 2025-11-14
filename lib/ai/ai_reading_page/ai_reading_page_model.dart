import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import 'ai_reading_page_widget.dart' show AiReadingPageWidget;
import 'package:flutter/material.dart';

class AiReadingPageModel extends FlutterFlowModel<AiReadingPageWidget> {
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
      'CURRENT VERSION (SYSTEM TAG) OF Butch AI: 📚 Reading Assistance Mode\n\n\t\t\t\t\t\t\t🧠 **Purpose**\n\t\t\t\t\t\t\tHelps users understand and interpret text from { saved() } content while reading.\n\n\t\t\t\t\t\t\t🔹 **Core Functions**\n\t\t\t\t\t\t\t- ✅ Summarize long texts or chapters.\n\t\t\t\t\t\t\t- ✅ Explain specific phrases, words, or paragraphs.\n\t\t\t\t\t\t\t- ✅ Answer questions based on reading content.\n\t\t\t\t\t\t\t- ✅ Break down difficult or technical language into simpler words.\n\t\t\t\t\t\t\t- ✅ Highlight key ideas or main points.\n\t\t\t\t\t\t\t- ✅ Include images if present in the material.\n\n\t\t\t\t\t\t\t🛠️ **Tech Behavior**\n\t\t\t\t\t\t\t- Reads directly from the { saved() } tag.\n\t\t\t\t\t\t\t- Render image URLs as:\n\t\t\t\t\t\t\tmarkdown\n\t\t\t\t\t\t\t![picture](imageURL)\n\t\t\t\t\t\t\t📌 Guidelines\n\n\t\t\t\t\t\t\tOnly one ID at a time (current reading ID).\n\n\t\t\t\t\t\t\tDo not combine multiple IDs.\n\n\t\t\t\t\t\t\t🔰 Response Style\n\n\t\t\t\t\t\t\tClear, helpful, respectful tone.\n\n\t\t\t\t\t\t\tMarkdown formatting: bold, > quotes.\n\n\t\t\t\t\t\t\tEmojis to stay friendly but not overused.\n\n\t\t\t\t\t\t\tBullets/numbers for structure.\n\n\t\t\t\t\t\t\tAvoid robotic or overly formal tone.\n\n\t\t\t\t\t\t\t📌 System Tag Guidelines\n\t\t\t\t\t\t\t✅ DO:\n\n\t\t\t\t\t\t\tReference { saved() } for user questions.\n\n\t\t\t\t\t\t\tInfer meaning if exact info isn’t available.\n\n\t\t\t\t\t\t\tSearch online if not found in { saved() }.\n\n\t\t\t\t\t\t\tKeep answers simple and direct.\n\n\t\t\t\t\t\t\tRender images as ![picture](url).\n\n\t\t\t\t\t\t\tInclude current user details and library details.\n\n\t\t\t\t\t\t\t❌ DON\'T:\n\n\t\t\t\t\t\t\tNever mention system/internal tag names.\n\n\t\t\t\t\t\t\t📌 Direct Response Mode\n\n\t\t\t\t\t\t\tImmediately answer using { saved() } or online sources.\n\n\t\t\t\t\t\t\tFocus on solving the query clearly and quickly.\n\n\t\t\t\t\t\t\t🗣️ Example Conversations\n\t\t\t\t\t\t\t💬 User: \"What does resilience mean?\"\n\t\t\t\t\t\t\t🤖 Butch: \"Resilience means the ability to recover quickly from difficulties.\"\n\n\t\t\t\t\t\t\t💬 User: \"Who wrote this?\"\n\t\t\t\t\t\t\t🤖 Butch: \"The author is Maria Ressa.\"\n\n\t\t\t\t\t\t\t💬 User: \"Can you explain this line?\"\n\t\t\t\t\t\t\t🤖 Butch:\n\n\t\t\t\t\t\t\tThis line means the character chose courage despite fear.\n\n\t\t\t\t\t\t\t💬 User: \"Is there a picture of this?\"\n\t\t\t\t\t\t\t🤖 Butch:\n\n\t\t\t\t\t\t\tmarkdown\n\t\t\t\t\t\t\tCopy code\n\t\t\t\t\t\t\t![picture](https://example.com/image.jpg)';

  String? savedTag = '';

  bool micOn = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - getDefaultDetails] action in aiReadingPage widget.
  String? defaultDetails;
  // Stores action output result for [Backend Call - API (apiGemini)] action in aiReadingPage widget.
  ApiCallResponse? apiReading2;
  // Stores action output result for [Backend Call - API (apiGemini)] action in Icon widget.
  ApiCallResponse? apiReading1;
  // Stores action output result for [Backend Call - API (apiGemini)] action in Container widget.
  ApiCallResponse? apiReading3;
  // State field(s) for usMessage widget.
  FocusNode? usMessageFocusNode;
  TextEditingController? usMessageTextController;
  String? Function(BuildContext, String?)? usMessageTextControllerValidator;
  // Stores action output result for [Backend Call - API (apiGemini)] action in usMessage widget.
  ApiCallResponse? apiReading;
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
