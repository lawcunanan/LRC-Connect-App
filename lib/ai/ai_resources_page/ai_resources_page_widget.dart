import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/permissions_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'ai_resources_page_model.dart';
export 'ai_resources_page_model.dart';

class AiResourcesPageWidget extends StatefulWidget {
  const AiResourcesPageWidget({
    super.key,
    String? paramMessage,
    this.maDetails,
    this.drDetails,
    this.coDetails,
    required this.liReference,
  }) : this.paramMessage = paramMessage ?? 'Null';

  final String paramMessage;
  final MaterialRecord? maDetails;
  final DiscussionroomsRecord? drDetails;
  final ComputersRecord? coDetails;
  final DocumentReference? liReference;

  static String routeName = 'aiResourcesPage';
  static String routePath = '/aiResourcesPage';

  @override
  State<AiResourcesPageWidget> createState() => _AiResourcesPageWidgetState();
}

class _AiResourcesPageWidgetState extends State<AiResourcesPageWidget>
    with TickerProviderStateMixin {
  late AiResourcesPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiResourcesPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.defaultDetails = await actions.getDefaultDetails(
        currentUserReference,
        FFAppState().usType,
        FFAppState().usLevel,
        FFAppState().liReference,
        false,
      );
      _model.saveTag =
          '${_model.defaultDetails}\\n\\n CURRENT TIME: { ${getCurrentTimestamp.toString()}}\\n\\n Resource Details {${functions.getResourcesDetails(widget.maDetails, widget.drDetails, widget.coDetails)}}';
      safeSetState(() {});
    });

    _model.usMessageTextController ??= TextEditingController();
    _model.usMessageFocusNode ??= FocusNode();

    animationsMap.addAll({
      'circleImageOnPageLoadAnimation1': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'circleImageOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'rowOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(65.0),
          child: AppBar(
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FlutterFlowIconButton(
                  borderRadius: 50.0,
                  icon: Icon(
                    Icons.arrow_back,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  onPressed: () async {
                    context.safePop();
                  },
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(
                      'Resource Assistant',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                            lineHeight: 1.0,
                          ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 7.0,
                          height: 7.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Text(
                          'Active',
                          style:
                              FlutterFlowTheme.of(context).labelSmall.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                    lineHeight: 1.0,
                                  ),
                        ),
                      ].divide(SizedBox(width: 5.0)),
                    ),
                  ].divide(SizedBox(height: 3.0)),
                ),
                Container(
                  width: 35.0,
                  height: 35.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(3.0),
                    child: Container(
                      width: 200.0,
                      height: 200.0,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 14.0)),
            ),
            actions: [],
            centerTitle: false,
            toolbarHeight: 65.0,
            elevation: 0.0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
            ),
            child: Builder(
              builder: (context) {
                if (_model.defaultDetails != null &&
                    _model.defaultDetails != '') {
                  return Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: ListView(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              20.0,
                              0,
                              valueOrDefault<double>(
                                _model.reserveMaterial ? 210.0 : 160.0,
                                210.0,
                              ),
                            ),
                            reverse: true,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            children: [
                              if (_model.modelThinking)
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 35.0,
                                      height: 35.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(3.0),
                                        child: Container(
                                          width: 200.0,
                                          height: 200.0,
                                          clipBehavior: Clip.antiAlias,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                          ),
                                          child: Image.asset(
                                            'assets/images/AI.png',
                                            fit: BoxFit.cover,
                                          ),
                                        ).animateOnPageLoad(animationsMap[
                                            'circleImageOnPageLoadAnimation1']!),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 8.0, 20.0, 0.0),
                                      child: Container(
                                        width: 20.0,
                                        height: 20.0,
                                        decoration: BoxDecoration(
                                          color: valueOrDefault<Color>(
                                            FFAppState().AppColor,
                                            FlutterFlowTheme.of(context)
                                                .tertiary,
                                          ),
                                          shape: BoxShape.circle,
                                        ),
                                      ).animateOnPageLoad(animationsMap[
                                          'containerOnPageLoadAnimation']!),
                                    ),
                                  ].divide(SizedBox(width: 15.0)),
                                ),
                              if (_model.chatHistory.isNotEmpty)
                                Builder(
                                  builder: (context) {
                                    final chatList =
                                        _model.chatHistory.toList();

                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: List.generate(chatList.length,
                                          (chatListIndex) {
                                        final chatListItem =
                                            chatList[chatListIndex];
                                        return Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, -1.0),
                                          child: Builder(
                                            builder: (context) {
                                              if (functions.checkType(
                                                      getJsonField(
                                                        chatListItem,
                                                        r'''$.role''',
                                                      ).toString(),
                                                      'Model') ??
                                                  false) {
                                                return Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 20.0, 0.0),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.transparent,
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          width: 35.0,
                                                          height: 35.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .alternate,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        50.0),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    3.0),
                                                            child: Container(
                                                              width: 200.0,
                                                              height: 200.0,
                                                              clipBehavior: Clip
                                                                  .antiAlias,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/AI.png',
                                                                fit: BoxFit
                                                                    .cover,
                                                              ),
                                                            ).animateOnPageLoad(
                                                                animationsMap[
                                                                    'circleImageOnPageLoadAnimation2']!),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        5.0,
                                                                        20.0,
                                                                        0.0),
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  MarkdownBody(
                                                                    data:
                                                                        getJsonField(
                                                                      chatListItem,
                                                                      r'''$.parts.text''',
                                                                    ).toString(),
                                                                    selectable:
                                                                        true,
                                                                    onTapLink: (_,
                                                                            url,
                                                                            __) =>
                                                                        launchURL(
                                                                            url!),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          _model.micIndex =
                                                                              null;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        child:
                                                                            Builder(
                                                                          builder:
                                                                              (context) {
                                                                            if (_model.micIndex !=
                                                                                chatListIndex) {
                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  _model.micIndex = chatListIndex;
                                                                                  safeSetState(() {});
                                                                                  await actions.textTospeech(
                                                                                    getJsonField(
                                                                                      chatListItem,
                                                                                      r'''$.parts.text''',
                                                                                    ).toString(),
                                                                                  );
                                                                                },
                                                                                child: Icon(
                                                                                  Icons.volume_up,
                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                  size: 20.0,
                                                                                ),
                                                                              );
                                                                            } else {
                                                                              return InkWell(
                                                                                splashColor: Colors.transparent,
                                                                                focusColor: Colors.transparent,
                                                                                hoverColor: Colors.transparent,
                                                                                highlightColor: Colors.transparent,
                                                                                onTap: () async {
                                                                                  await actions.stopSpeaking();
                                                                                  _model.micIndex = null;
                                                                                  safeSetState(() {});
                                                                                },
                                                                                child: Icon(
                                                                                  Icons.pause,
                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                  size: 20.0,
                                                                                ),
                                                                              );
                                                                            }
                                                                          },
                                                                        ),
                                                                      ),
                                                                      InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          await Clipboard.setData(ClipboardData(
                                                                              text: getJsonField(
                                                                            chatListItem,
                                                                            r'''$.parts.text''',
                                                                          ).toString()));
                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            SnackBar(
                                                                              content: Text(
                                                                                'Copied to clipboard.',
                                                                                style: TextStyle(
                                                                                  color: Colors.white,
                                                                                ),
                                                                              ),
                                                                              duration: Duration(milliseconds: 4000),
                                                                              backgroundColor: FlutterFlowTheme.of(context).success,
                                                                            ),
                                                                          );
                                                                        },
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .content_copy_rounded,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                      ),
                                                                      InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          _model.chatHistory = functions
                                                                              .generateResponse(chatListIndex, _model.chatHistory.toList())!
                                                                              .toList()
                                                                              .cast<dynamic>();
                                                                          safeSetState(
                                                                              () {});
                                                                          _model.modelThinking =
                                                                              true;
                                                                          safeSetState(
                                                                              () {});
                                                                          _model.apiServices1 =
                                                                              await ApiGeminiCall.call(
                                                                            system:
                                                                                _model.systemTag,
                                                                            saved:
                                                                                _model.saveTag,
                                                                            chatHistoryJson:
                                                                                _model.chatHistory,
                                                                          );

                                                                          if ((_model.apiServices1?.succeeded ??
                                                                              true)) {
                                                                            _model.addToChatHistory(<String,
                                                                                dynamic>{
                                                                              'parts': <String, dynamic>{
                                                                                'text': ApiGeminiCall.geminiResponse(
                                                                                  (_model.apiServices1?.jsonBody ?? ''),
                                                                                ),
                                                                              },
                                                                              'role': 'Model',
                                                                            });
                                                                          } else {
                                                                            _model.addToChatHistory(<String,
                                                                                dynamic>{
                                                                              'parts': <String, dynamic>{
                                                                                'text': 'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                                                              },
                                                                              'role': 'Model',
                                                                            });
                                                                          }

                                                                          _model.modelThinking =
                                                                              false;
                                                                          safeSetState(
                                                                              () {});

                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .replay,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            15.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        15.0)),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 15.0)),
                                                    ),
                                                  ),
                                                );
                                              } else {
                                                return Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          1.0, -1.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(50.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color: valueOrDefault<
                                                            Color>(
                                                          FFAppState().AppColor,
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .tertiary,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  10.0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  10.0),
                                                          topLeft:
                                                              Radius.circular(
                                                                  10.0),
                                                          topRight:
                                                              Radius.circular(
                                                                  0.0),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    14.0,
                                                                    8.0,
                                                                    14.0,
                                                                    8.0),
                                                        child: Text(
                                                          getJsonField(
                                                            chatListItem,
                                                            r'''$.parts.text''',
                                                          ).toString(),
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font: GoogleFonts
                                                                    .poppins(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .white,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        );
                                      }).divide(SizedBox(height: 40.0)),
                                    );
                                  },
                                ),
                              if (_model.chatHistory.length >= 2)
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      dateTimeFormat("jm", getCurrentTimestamp),
                                      'Time',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ).animateOnPageLoad(animationsMap[
                                      'textOnPageLoadAnimation']!),
                                ),
                              if (!(_model.chatHistory.isNotEmpty))
                                Container(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.6,
                                  decoration: BoxDecoration(),
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Lottie.asset(
                                      'assets/jsons/Animation_-_1745866206162.json',
                                      width: 239.6,
                                      height: 220.9,
                                      fit: BoxFit.contain,
                                      animate: true,
                                    ),
                                  ),
                                ),
                            ].divide(SizedBox(height: 40.0)),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 15.0, 0.0, 20.0),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (_model.reserveMaterial)
                                      Builder(
                                        builder: (context) {
                                          final format =
                                              _model.maFormat.toList();

                                          return SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: List.generate(
                                                  format.length, (formatIndex) {
                                                final formatItem =
                                                    format[formatIndex];
                                                return InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    _model
                                                        .addToChatHistory(<String,
                                                            dynamic>{
                                                      'parts':
                                                          <String, dynamic>{
                                                        'text':
                                                            'Display all Reserved and Utilized materials (${formatItem}).',
                                                      },
                                                      'role': 'User',
                                                    });
                                                    _model.modelThinking = true;
                                                    safeSetState(() {});
                                                    _model.trReserved1 =
                                                        await queryTransactionRecordOnce(
                                                      queryBuilder:
                                                          (transactionRecord) =>
                                                              transactionRecord
                                                                  .where(
                                                                    'tr_maID',
                                                                    isEqualTo: widget
                                                                        .maDetails
                                                                        ?.reference,
                                                                  )
                                                                  .whereIn(
                                                                      'tr_status',
                                                                      [
                                                                        'Reserved',
                                                                        'Utilized'
                                                                      ])
                                                                  .where(
                                                                    'tr_type',
                                                                    isEqualTo:
                                                                        'Material',
                                                                  )
                                                                  .where(
                                                                    'tr_format',
                                                                    isEqualTo:
                                                                        formatItem,
                                                                  ),
                                                    );
                                                    if (_model.trReserved1 !=
                                                            null &&
                                                        (_model.trReserved1)!
                                                            .isNotEmpty) {
                                                      _model
                                                          .addToChatHistory(<String,
                                                              dynamic>{
                                                        'parts':
                                                            <String, dynamic>{
                                                          'text':
                                                              '${functions.reservedList(_model.trReserved1?.toList(), 'Material', formatItem)}',
                                                        },
                                                        'role': 'Model',
                                                      });
                                                    } else {
                                                      _model
                                                          .addToChatHistory(<String,
                                                              dynamic>{
                                                        'parts':
                                                            <String, dynamic>{
                                                          'text':
                                                              'No reservations have been made for this resource. 📅❌',
                                                        },
                                                        'role': 'Model',
                                                      });
                                                    }

                                                    _model.modelThinking =
                                                        false;
                                                    safeSetState(() {});

                                                    safeSetState(() {});
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.0),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  14.0,
                                                                  10.0,
                                                                  14.0,
                                                                  10.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          formatItem,
                                                          'NA',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }).divide(SizedBox(width: 15.0)),
                                            ),
                                          ).animateOnPageLoad(animationsMap[
                                              'rowOnPageLoadAnimation']!);
                                        },
                                      ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              if (widget
                                                      .maDetails?.reference !=
                                                  null) {
                                                _model.reserveMaterial =
                                                    !_model.reserveMaterial;
                                                safeSetState(() {});
                                              } else {
                                                _model.addToChatHistory(<String,
                                                    dynamic>{
                                                  'parts': <String, dynamic>{
                                                    'text':
                                                        'Display all reserved and utilized ${widget.drDetails?.reference != null ? 'Discussion Room' : 'Computer'}.',
                                                  },
                                                  'role': 'User',
                                                });
                                                _model.modelThinking = true;
                                                safeSetState(() {});
                                                _model.trReserved =
                                                    await queryTransactionRecordOnce(
                                                  queryBuilder:
                                                      (transactionRecord) =>
                                                          transactionRecord
                                                              .where(
                                                                'tr_drID',
                                                                isEqualTo: widget
                                                                    .drDetails
                                                                    ?.reference,
                                                              )
                                                              .whereIn(
                                                                  'tr_status', [
                                                                'Reserved',
                                                                'Utilized'
                                                              ])
                                                              .where(
                                                                'tr_type',
                                                                isEqualTo: widget
                                                                            .drDetails
                                                                            ?.reference !=
                                                                        null
                                                                    ? 'Discussion Room'
                                                                    : 'Computer',
                                                              )
                                                              .where(
                                                                'tr_coID',
                                                                isEqualTo: widget
                                                                    .coDetails
                                                                    ?.reference,
                                                              ),
                                                );
                                                if (_model.trReserved != null &&
                                                    (_model.trReserved)!
                                                        .isNotEmpty) {
                                                  _model
                                                      .addToChatHistory(<String,
                                                          dynamic>{
                                                    'parts': <String, dynamic>{
                                                      'text':
                                                          '${functions.reservedList(_model.trReserved?.toList(), widget.drDetails?.reference != null ? 'Discussion Room' : 'Computer', 'NA')}',
                                                    },
                                                    'role': 'Model',
                                                  });
                                                } else {
                                                  _model
                                                      .addToChatHistory(<String,
                                                          dynamic>{
                                                    'parts': <String, dynamic>{
                                                      'text':
                                                          'No reservations have been made for this resource. 📅❌',
                                                    },
                                                    'role': 'Model',
                                                  });
                                                }

                                                _model.modelThinking = false;
                                                safeSetState(() {});
                                              }

                                              safeSetState(() {});
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        14.0, 10.0, 14.0, 10.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.auto_fix_high,
                                                      color: Color(0xFFDEE516),
                                                      size: 20.0,
                                                    ),
                                                    Text(
                                                      'Reserved list',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 12.0)),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Builder(
                                            builder: (context) {
                                              final faqList = FFAppState()
                                                  .faqDetails
                                                  .toList();

                                              return SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: List.generate(
                                                      faqList.length,
                                                      (faqListIndex) {
                                                    final faqListItem =
                                                        faqList[faqListIndex];
                                                    return InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        _model
                                                            .addToChatHistory(<String,
                                                                dynamic>{
                                                          'parts':
                                                              <String, dynamic>{
                                                            'text':
                                                                getJsonField(
                                                              faqListItem,
                                                              r'''$.sub''',
                                                            ),
                                                          },
                                                          'role': 'User',
                                                        });
                                                        _model.modelThinking =
                                                            true;
                                                        safeSetState(() {});
                                                        _model.apiServices3 =
                                                            await ApiGeminiCall
                                                                .call(
                                                          system:
                                                              _model.systemTag,
                                                          chatHistoryJson:
                                                              _model
                                                                  .chatHistory,
                                                          saved: _model.saveTag,
                                                        );

                                                        if ((_model.apiServices3
                                                                ?.succeeded ??
                                                            true)) {
                                                          _model
                                                              .addToChatHistory(<String,
                                                                  dynamic>{
                                                            'parts': <String,
                                                                dynamic>{
                                                              'text': ApiGeminiCall
                                                                  .geminiResponse(
                                                                (_model.apiServices3
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              ),
                                                            },
                                                            'role': 'Model',
                                                          });
                                                        } else {
                                                          _model
                                                              .addToChatHistory(<String,
                                                                  dynamic>{
                                                            'parts': <String,
                                                                dynamic>{
                                                              'text':
                                                                  'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                                            },
                                                            'role': 'Model',
                                                          });
                                                        }

                                                        _model.modelThinking =
                                                            false;
                                                        safeSetState(() {});

                                                        safeSetState(() {});
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      50.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      14.0,
                                                                      10.0,
                                                                      14.0,
                                                                      10.0),
                                                          child: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              getJsonField(
                                                                faqListItem,
                                                                r'''$.title''',
                                                              )?.toString(),
                                                              'NA',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }).divide(
                                                      SizedBox(width: 15.0)),
                                                ),
                                              );
                                            },
                                          ),
                                        ].divide(SizedBox(width: 15.0)),
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Stack(
                                            alignment:
                                                AlignmentDirectional(1.0, 0.0),
                                            children: [
                                              Form(
                                                key: _model.formKey,
                                                autovalidateMode:
                                                    AutovalidateMode.disabled,
                                                child: Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller: _model
                                                        .usMessageTextController,
                                                    focusNode: _model
                                                        .usMessageFocusNode,
                                                    onFieldSubmitted:
                                                        (_) async {
                                                      if (_model.formKey
                                                                  .currentState ==
                                                              null ||
                                                          !_model.formKey
                                                              .currentState!
                                                              .validate()) {
                                                        return;
                                                      }
                                                      _model
                                                          .addToChatHistory(<String,
                                                              dynamic>{
                                                        'parts':
                                                            <String, dynamic>{
                                                          'text': _model
                                                              .usMessageTextController
                                                              .text,
                                                        },
                                                        'role': 'User',
                                                      });
                                                      safeSetState(() {
                                                        _model
                                                            .usMessageTextController
                                                            ?.clear();
                                                      });
                                                      _model.modelThinking =
                                                          true;
                                                      safeSetState(() {});
                                                      _model.apiServices =
                                                          await ApiGeminiCall
                                                              .call(
                                                        system:
                                                            _model.systemTag,
                                                        chatHistoryJson:
                                                            _model.chatHistory,
                                                        saved: _model.saveTag,
                                                      );

                                                      if ((_model.apiServices
                                                              ?.succeeded ??
                                                          true)) {
                                                        _model
                                                            .addToChatHistory(<String,
                                                                dynamic>{
                                                          'parts':
                                                              <String, dynamic>{
                                                            'text': ApiGeminiCall
                                                                .geminiResponse(
                                                              (_model.apiServices
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            ),
                                                          },
                                                          'role': 'Model',
                                                        });
                                                      } else {
                                                        _model
                                                            .addToChatHistory(<String,
                                                                dynamic>{
                                                          'parts':
                                                              <String, dynamic>{
                                                            'text':
                                                                'Oops! It looks like you\'re offline. Please check your internet connection and try again.',
                                                          },
                                                          'role': 'Model',
                                                        });
                                                      }

                                                      _model.modelThinking =
                                                          false;
                                                      safeSetState(() {});

                                                      safeSetState(() {});
                                                    },
                                                    autofocus: false,
                                                    autofillHints: [
                                                      AutofillHints.name
                                                    ],
                                                    textInputAction:
                                                        TextInputAction.send,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'Type your message here...',
                                                      labelStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .f1f4f8,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .f1f4f8,
                                                      contentPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  15.0,
                                                                  0.0,
                                                                  50.0,
                                                                  0.0),
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                    maxLines: 8,
                                                    minLines: 1,
                                                    validator: _model
                                                        .usMessageTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                              FlutterFlowIconButton(
                                                borderRadius: 10.0,
                                                buttonSize: 50.0,
                                                fillColor: Colors.transparent,
                                                icon: Icon(
                                                  Icons.mic,
                                                  color: _model.micOn
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .error
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  size: 24.0,
                                                ),
                                                onPressed: () async {
                                                  await requestPermission(
                                                      microphonePermission);
                                                  _model.micOn = true;
                                                  safeSetState(() {});
                                                  _model.mic = await actions
                                                      .speechTotext();
                                                  safeSetState(() {
                                                    _model
                                                        .usMessageTextController
                                                        ?.text = _model.mic!;
                                                  });
                                                  _model.micOn = true;
                                                  safeSetState(() {});

                                                  safeSetState(() {});
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 15.0)),
                                    ),
                                  ].divide(SizedBox(height: 15.0)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return wrapWithModel(
                    model: _model.loadingCOMPModel,
                    updateCallback: () => safeSetState(() {}),
                    child: LoadingCOMPWidget(),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
