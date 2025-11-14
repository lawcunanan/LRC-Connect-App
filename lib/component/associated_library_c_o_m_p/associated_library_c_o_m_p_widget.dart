import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/book_c_o_m_p/book_c_o_m_p_widget.dart';
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'associated_library_c_o_m_p_model.dart';
export 'associated_library_c_o_m_p_model.dart';

class AssociatedLibraryCOMPWidget extends StatefulWidget {
  const AssociatedLibraryCOMPWidget({
    super.key,
    required this.usReference,
  });

  final DocumentReference? usReference;

  @override
  State<AssociatedLibraryCOMPWidget> createState() =>
      _AssociatedLibraryCOMPWidgetState();
}

class _AssociatedLibraryCOMPWidgetState
    extends State<AssociatedLibraryCOMPWidget> with TickerProviderStateMixin {
  late AssociatedLibraryCOMPModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AssociatedLibraryCOMPModel());

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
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
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: MediaQuery.sizeOf(context).height * 0.9,
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 0.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 70.0,
                      height: 5.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).alternate,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.local_library,
                                    color: valueOrDefault<Color>(
                                      FFAppState().AppColor,
                                      FlutterFlowTheme.of(context).tertiary,
                                    ),
                                    size: 24.0,
                                  ),
                                  Text(
                                    'Associated Library',
                                    style: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(width: 12.0)),
                              ),
                              Text(
                                'Choose a library to access management features',
                                textAlign: TextAlign.end,
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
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
                                    ),
                              ),
                            ].divide(SizedBox(height: 3.0)),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(),
                          child: AuthUserStreamWidget(
                            builder: (context) => Builder(
                              builder: (context) {
                                final libraryList =
                                    (currentUserDocument?.usLibrary.toList() ??
                                            [])
                                        .toList();
                                if (libraryList.isEmpty) {
                                  return Center(
                                    child: Container(
                                      height:
                                          MediaQuery.sizeOf(context).height *
                                              0.6,
                                      child: BookCOMPWidget(),
                                    ),
                                  );
                                }

                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  primary: false,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: libraryList.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 30.0),
                                  itemBuilder: (context, libraryListIndex) {
                                    final libraryListItem =
                                        libraryList[libraryListIndex];
                                    return StreamBuilder<LibraryRecord>(
                                      stream: LibraryRecord.getDocument(
                                          libraryListItem.usLiID!),
                                      builder: (context, snapshot) {
                                        // Customize what your widget looks like when it's loading.
                                        if (!snapshot.hasData) {
                                          return Center(
                                            child: SizedBox(
                                              width: 40.0,
                                              height: 40.0,
                                              child: SpinKitRipple(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                size: 40.0,
                                              ),
                                            ),
                                          );
                                        }

                                        final containerLibraryRecord =
                                            snapshot.data!;

                                        return Container(
                                          width: 100.0,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                width: double.infinity,
                                                height: 120.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(0.0),
                                                    bottomRight:
                                                        Radius.circular(0.0),
                                                    topLeft:
                                                        Radius.circular(10.0),
                                                    topRight:
                                                        Radius.circular(10.0),
                                                  ),
                                                ),
                                                child: Stack(
                                                  children: [
                                                    Builder(
                                                      builder: (context) {
                                                        if (containerLibraryRecord
                                                                    .liPhotoURL ==
                                                                '') {
                                                          return ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      10.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      10.0),
                                                            ),
                                                            child: Image.asset(
                                                              'assets/images/Blue_Modern_Artificial_Intelligence_Technology_Logo__1_-removebg-preview.png',
                                                              width: double
                                                                  .infinity,
                                                              height: double
                                                                  .infinity,
                                                              fit: BoxFit
                                                                  .contain,
                                                            ),
                                                          );
                                                        } else {
                                                          return ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      0.0),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          0.0),
                                                              topLeft: Radius
                                                                  .circular(
                                                                      10.0),
                                                              topRight: Radius
                                                                  .circular(
                                                                      10.0),
                                                            ),
                                                            child:
                                                                CachedNetworkImage(
                                                              fadeInDuration:
                                                                  Duration(
                                                                      milliseconds:
                                                                          500),
                                                              fadeOutDuration:
                                                                  Duration(
                                                                      milliseconds:
                                                                          500),
                                                              imageUrl:
                                                                  containerLibraryRecord
                                                                      .liPhotoURL,
                                                              width: double
                                                                  .infinity,
                                                              height: double
                                                                  .infinity,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                    ),
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              1.0, -1.0),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    15.0,
                                                                    15.0,
                                                                    0.0),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .success,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20.0),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        5.0,
                                                                        12.0,
                                                                        5.0),
                                                            child: Text(
                                                              'Active',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    color: Colors
                                                                        .white,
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
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                decoration: BoxDecoration(),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            valueOrDefault<
                                                                String>(
                                                              containerLibraryRecord
                                                                  .liName,
                                                              'Library Name',
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.3,
                                                                ),
                                                          ),
                                                          Text(
                                                            valueOrDefault<
                                                                String>(
                                                              containerLibraryRecord
                                                                  .liSchoolname,
                                                              'School Name',
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 3.0)),
                                                      ),
                                                    ),
                                                    FlutterFlowIconButton(
                                                      borderRadius: 8.0,
                                                      buttonSize: 40.0,
                                                      icon: Icon(
                                                        Icons
                                                            .arrow_forward_ios_outlined,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        size: 20.0,
                                                      ),
                                                      showLoadingIndicator:
                                                          true,
                                                      onPressed: () async {
                                                        FFAppState().usLevel =
                                                            libraryListItem
                                                                .usLevel;
                                                        FFAppState().usType =
                                                            libraryListItem
                                                                .usType;
                                                        FFAppState()
                                                                .liReference =
                                                            libraryListItem
                                                                .usLiID;
                                                        safeSetState(() {});
                                                        _model.loReference =
                                                            await queryLogsRecordOnce(
                                                          queryBuilder:
                                                              (logsRecord) =>
                                                                  logsRecord
                                                                      .where(
                                                                        'lo_usID',
                                                                        isEqualTo:
                                                                            currentUserReference,
                                                                      )
                                                                      .where(
                                                                        'lo_type',
                                                                        isEqualTo:
                                                                            'onApp',
                                                                      )
                                                                      .where(
                                                                        'lo_status',
                                                                        isEqualTo:
                                                                            'Active',
                                                                      ),
                                                          singleRecord: true,
                                                        ).then((s) =>
                                                                s.firstOrNull);
                                                        if ((_model.loReference
                                                                    ?.reference !=
                                                                null) &&
                                                            (libraryListItem
                                                                    .usLiID !=
                                                                _model
                                                                    .loReference
                                                                    ?.loLiID)) {
                                                          await _model
                                                              .loReference!
                                                              .reference
                                                              .update(
                                                                  createLogsRecordData(
                                                            loTimeOut:
                                                                getCurrentTimestamp,
                                                            loStatus:
                                                                'Inactive',
                                                          ));

                                                          await AudittrailRecord
                                                              .collection
                                                              .doc()
                                                              .set(
                                                                  createAudittrailRecordData(
                                                                auLiID: _model
                                                                    .loReference
                                                                    ?.loLiID,
                                                                auActionType:
                                                                    'Exit',
                                                                auStatus: 'Low',
                                                                auDescription:
                                                                    'User \"${valueOrDefault(currentUserDocument?.usFname, '')} ${valueOrDefault(currentUserDocument?.usMname, '')} ${valueOrDefault(currentUserDocument?.usLname, '')}\" (QR: ${valueOrDefault(currentUserDocument?.usQr, '')})  exited the library via onApp',
                                                                auDevice:
                                                                    FFAppState()
                                                                        .deviceInfo,
                                                                auIpAddress:
                                                                    FFAppState()
                                                                        .ipV4,
                                                                auCreatedAt:
                                                                    getCurrentTimestamp,
                                                                auUsID:
                                                                    currentUserReference,
                                                              ));
                                                        }
                                                        if ((_model.loReference
                                                                    ?.reference ==
                                                                null) ||
                                                            ((_model.loReference
                                                                        ?.reference !=
                                                                    null) &&
                                                                (_model.loReference
                                                                        ?.loLiID !=
                                                                    libraryListItem
                                                                        .usLiID))) {
                                                          await LogsRecord
                                                              .collection
                                                              .doc()
                                                              .set(
                                                                  createLogsRecordData(
                                                                loLiID:
                                                                    libraryListItem
                                                                        .usLiID,
                                                                loUsID:
                                                                    currentUserReference,
                                                                loType: 'onApp',
                                                                loTimeIn:
                                                                    getCurrentTimestamp,
                                                                loStatus:
                                                                    'Active',
                                                                loCreatedAt:
                                                                    getCurrentTimestamp,
                                                              ));

                                                          await AudittrailRecord
                                                              .collection
                                                              .doc()
                                                              .set(
                                                                  createAudittrailRecordData(
                                                                auLiID:
                                                                    libraryListItem
                                                                        .usLiID,
                                                                auActionType:
                                                                    'Entry',
                                                                auStatus: 'Low',
                                                                auDescription:
                                                                    'User \"${valueOrDefault(currentUserDocument?.usFname, '')} ${valueOrDefault(currentUserDocument?.usMname, '')} ${valueOrDefault(currentUserDocument?.usLname, '')}\" (QR: ${valueOrDefault(currentUserDocument?.usQr, '')})  entered the library via onApp',
                                                                auDevice:
                                                                    FFAppState()
                                                                        .deviceInfo,
                                                                auIpAddress:
                                                                    FFAppState()
                                                                        .ipV4,
                                                                auCreatedAt:
                                                                    getCurrentTimestamp,
                                                                auUsID:
                                                                    currentUserReference,
                                                              ));
                                                        }
                                                        Navigator.pop(context);

                                                        context.pushNamed(
                                                          HomePAGEWidget
                                                              .routeName,
                                                          extra: <String,
                                                              dynamic>{
                                                            kTransitionInfoKey:
                                                                TransitionInfo(
                                                              hasTransition:
                                                                  true,
                                                              transitionType:
                                                                  PageTransitionType
                                                                      .fade,
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      300),
                                                            ),
                                                          },
                                                        );

                                                        safeSetState(() {});
                                                      },
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 15.0)),
                                                ),
                                              ),
                                            ].divide(SizedBox(height: 15.0)),
                                          ),
                                        ).animateOnPageLoad(animationsMap[
                                            'containerOnPageLoadAnimation']!);
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ]
                          .divide(SizedBox(height: 30.0))
                          .addToEnd(SizedBox(height: 20.0)),
                    ),
                  ),
                ),
              ),
            ].divide(SizedBox(height: 15.0)),
          ),
        ),
      ),
    );
  }
}
