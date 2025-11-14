import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'option_qr_c_o_m_p_model.dart';
export 'option_qr_c_o_m_p_model.dart';

class OptionQrCOMPWidget extends StatefulWidget {
  const OptionQrCOMPWidget({
    super.key,
    required this.liReference,
  });

  final DocumentReference? liReference;

  @override
  State<OptionQrCOMPWidget> createState() => _OptionQrCOMPWidgetState();
}

class _OptionQrCOMPWidgetState extends State<OptionQrCOMPWidget>
    with TickerProviderStateMixin {
  late OptionQrCOMPModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OptionQrCOMPModel());

    _model.usCodeTextController ??= TextEditingController();
    _model.usCodeFocusNode ??= FocusNode();

    animationsMap.addAll({
      'textFieldOnPageLoadAnimation': AnimationInfo(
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
          padding: EdgeInsets.all(20.0),
          child: SingleChildScrollView(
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
                Container(
                  width: double.infinity,
                  height: 120.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.scanValue =
                                await FlutterBarcodeScanner.scanBarcode(
                              '#C62828', // scanning line color
                              'Cancel', // cancel button text
                              true, // whether to show the flash icon
                              ScanMode.QR,
                            );

                            if (_model.scanValue != '-1') {
                              if (functions.scanCode(
                                  _model.scanValue, 'MTL')!) {
                                _model.maReference =
                                    await queryMaterialRecordOnce(
                                  queryBuilder: (materialRecord) =>
                                      materialRecord
                                          .where(
                                            'ma_liID',
                                            isEqualTo: widget.liReference,
                                          )
                                          .where(
                                            'ma_qr',
                                            isEqualTo: _model.scanValue,
                                          ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.maReference?.reference != null) {
                                  if (FFAppState().scannerCode) {
                                    await ScannerRecord.collection
                                        .doc()
                                        .set(createScannerRecordData(
                                          scLiID: widget.liReference,
                                          scUsID: currentUserReference,
                                          scCode: _model.scanValue,
                                          scCreatedAt: getCurrentTimestamp,
                                          scId:
                                              _model.maReference?.reference.id,
                                        ));
                                  }

                                  context.pushNamed(
                                    MaterialDetailsPAGEWidget.routeName,
                                    queryParameters: {
                                      'maReference': serializeParam(
                                        _model.maReference?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Not existing material!',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                }
                              } else if (functions.scanCode(
                                  _model.scanValue, 'DRM')!) {
                                _model.drReference =
                                    await queryDiscussionroomsRecordOnce(
                                  queryBuilder: (discussionroomsRecord) =>
                                      discussionroomsRecord
                                          .where(
                                            'dr_liID',
                                            isEqualTo: widget.liReference,
                                          )
                                          .where(
                                            'dr_qr',
                                            isEqualTo: _model.scanValue,
                                          ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.drReference?.reference != null) {
                                  if (FFAppState().scannerCode) {
                                    await ScannerRecord.collection
                                        .doc()
                                        .set(createScannerRecordData(
                                          scLiID: widget.liReference,
                                          scUsID: currentUserReference,
                                          scCode: _model.scanValue,
                                          scCreatedAt: getCurrentTimestamp,
                                          scId:
                                              _model.drReference?.reference.id,
                                        ));
                                  }

                                  context.pushNamed(
                                    DiscussionDetailsPAGEWidget.routeName,
                                    queryParameters: {
                                      'drReference': serializeParam(
                                        _model.drReference?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Not existing discussion room!',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                }
                              } else if (functions.scanCode(
                                  _model.scanValue, 'CMP')!) {
                                _model.coReference =
                                    await queryComputersRecordOnce(
                                  queryBuilder: (computersRecord) =>
                                      computersRecord
                                          .where(
                                            'co_liID',
                                            isEqualTo: widget.liReference,
                                          )
                                          .where(
                                            'co_qr',
                                            isEqualTo: _model.scanValue,
                                          ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.coReference?.reference != null) {
                                  if (FFAppState().scannerCode) {
                                    await ScannerRecord.collection
                                        .doc()
                                        .set(createScannerRecordData(
                                          scLiID: widget.liReference,
                                          scUsID: currentUserReference,
                                          scCode: _model.scanValue,
                                          scCreatedAt: getCurrentTimestamp,
                                          scId:
                                              _model.coReference?.reference.id,
                                        ));
                                  }

                                  context.pushNamed(
                                    ComputerDetailsPAGEWidget.routeName,
                                    queryParameters: {
                                      'coReference': serializeParam(
                                        _model.coReference?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Not existing computer!',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                }
                              } else if (functions.scanCode(
                                  _model.scanValue, 'SHV')!) {
                                _model.shReference =
                                    await queryShelvesRecordOnce(
                                  queryBuilder: (shelvesRecord) => shelvesRecord
                                      .where(
                                        'sh_liID',
                                        isEqualTo: widget.liReference,
                                      )
                                      .where(
                                        'sh_qr',
                                        isEqualTo: _model.scanValue,
                                      ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.shReference?.reference != null) {
                                  context.pushNamed(
                                    MaterialslistPAGEWidget.routeName,
                                    queryParameters: {
                                      'liReference': serializeParam(
                                        widget.liReference,
                                        ParamType.DocumentReference,
                                      ),
                                      'shReference': serializeParam(
                                        _model.shReference?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Not existing shelf!',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                }
                              } else if (functions.scanCode(
                                  _model.scanValue, 'TRN')!) {
                                _model.trReference =
                                    await queryTransactionRecordOnce(
                                  queryBuilder: (transactionRecord) =>
                                      transactionRecord
                                          .where(
                                            'tr_liID',
                                            isEqualTo: widget.liReference,
                                          )
                                          .where(
                                            'tr_usID',
                                            isEqualTo: (FFAppState().usLevel ==
                                                        'USR-5') ||
                                                    (FFAppState().usLevel ==
                                                        'USR-6')
                                                ? currentUserReference
                                                : null,
                                          )
                                          .where(
                                            'tr_qr',
                                            isEqualTo: _model.scanValue,
                                          ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.trReference?.reference != null) {
                                  if (FFAppState().scannerCode) {
                                    await ScannerRecord.collection
                                        .doc()
                                        .set(createScannerRecordData(
                                          scLiID: widget.liReference,
                                          scUsID: currentUserReference,
                                          scCode: _model.scanValue,
                                          scCreatedAt: getCurrentTimestamp,
                                          scId:
                                              _model.trReference?.reference.id,
                                        ));
                                  }

                                  context.pushNamed(
                                    RecieptPAGEWidget.routeName,
                                    queryParameters: {
                                      'trReference': serializeParam(
                                        _model.trReference?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Not existing transaction!',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                }
                              } else if (functions.scanCode(
                                  _model.scanValue, 'USR')!) {
                                _model.usReference = await queryUsersRecordOnce(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.where(
                                    'us_qr',
                                    isEqualTo: _model.scanValue,
                                  ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.usReference?.reference != null) {
                                  if (FFAppState().scannerCode) {
                                    await ScannerRecord.collection
                                        .doc()
                                        .set(createScannerRecordData(
                                          scLiID: widget.liReference,
                                          scUsID: currentUserReference,
                                          scCode: _model.scanValue,
                                          scCreatedAt: getCurrentTimestamp,
                                          scId:
                                              _model.usReference?.reference.id,
                                        ));
                                  }

                                  context.pushNamed(
                                    ProfileDetailsPAGEWidget.routeName,
                                    queryParameters: {
                                      'usReference': serializeParam(
                                        _model.usReference?.reference,
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      kTransitionInfoKey: TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Not existing user!',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                    ),
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Invalid code',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).error,
                                  ),
                                );
                              }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Invalid code!',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }

                            Navigator.pop(context);

                            safeSetState(() {});
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 50.0,
                                  height: 50.0,
                                  decoration: BoxDecoration(
                                    color: valueOrDefault<Color>(
                                      FFAppState().AppColor,
                                      FlutterFlowTheme.of(context).tertiary,
                                    ),
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  child: Icon(
                                    Icons.barcode_reader,
                                    color: FlutterFlowTheme.of(context).info,
                                    size: 24.0,
                                  ),
                                ),
                                Text(
                                  'Scan',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        ),
                        Container(
                          width: 1.0,
                          height: 80.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).alternate,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 50.0,
                                height: 50.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  borderRadius: BorderRadius.circular(30.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                    width: 2.0,
                                  ),
                                ),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.manual = !_model.manual;
                                    safeSetState(() {});
                                  },
                                  child: Icon(
                                    Icons.keyboard,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 24.0,
                                  ),
                                ),
                              ),
                              Text(
                                'Manual Input',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  child: Visibility(
                    visible: _model.manual,
                    child: Container(
                      width: double.infinity,
                      child: TextFormField(
                        controller: _model.usCodeTextController,
                        focusNode: _model.usCodeFocusNode,
                        onFieldSubmitted: (_) async {
                          if (functions.scanCode(
                              _model.usCodeTextController.text, 'MTL')!) {
                            _model.maReferenceInput =
                                await queryMaterialRecordOnce(
                              queryBuilder: (materialRecord) => materialRecord
                                  .where(
                                    'ma_liID',
                                    isEqualTo: widget.liReference,
                                  )
                                  .where(
                                    'ma_qr',
                                    isEqualTo: _model.usCodeTextController.text,
                                  ),
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            if (_model.maReferenceInput?.reference != null) {
                              if (FFAppState().scannerCode) {
                                await ScannerRecord.collection
                                    .doc()
                                    .set(createScannerRecordData(
                                      scLiID: widget.liReference,
                                      scUsID: currentUserReference,
                                      scCode: _model.usCodeTextController.text,
                                      scCreatedAt: getCurrentTimestamp,
                                      scId:
                                          _model.maReferenceInput?.reference.id,
                                    ));
                              }

                              context.pushNamed(
                                MaterialDetailsPAGEWidget.routeName,
                                queryParameters: {
                                  'maReference': serializeParam(
                                    _model.maReferenceInput?.reference,
                                    ParamType.DocumentReference,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Not existing material!',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }
                          } else if (functions.scanCode(
                              _model.usCodeTextController.text, 'DRM')!) {
                            _model.drReferenceInput =
                                await queryDiscussionroomsRecordOnce(
                              queryBuilder: (discussionroomsRecord) =>
                                  discussionroomsRecord
                                      .where(
                                        'dr_liID',
                                        isEqualTo: widget.liReference,
                                      )
                                      .where(
                                        'dr_qr',
                                        isEqualTo:
                                            _model.usCodeTextController.text,
                                      ),
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            if (_model.drReferenceInput?.reference != null) {
                              if (FFAppState().scannerCode) {
                                await ScannerRecord.collection
                                    .doc()
                                    .set(createScannerRecordData(
                                      scLiID: widget.liReference,
                                      scUsID: currentUserReference,
                                      scCode: _model.usCodeTextController.text,
                                      scCreatedAt: getCurrentTimestamp,
                                      scId:
                                          _model.drReferenceInput?.reference.id,
                                    ));
                              }

                              context.pushNamed(
                                DiscussionDetailsPAGEWidget.routeName,
                                queryParameters: {
                                  'drReference': serializeParam(
                                    _model.drReferenceInput?.reference,
                                    ParamType.DocumentReference,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Not existing discussion room!',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }
                          } else if (functions.scanCode(
                              _model.usCodeTextController.text, 'CMP')!) {
                            _model.coReferenceInput =
                                await queryComputersRecordOnce(
                              queryBuilder: (computersRecord) => computersRecord
                                  .where(
                                    'co_liID',
                                    isEqualTo: widget.liReference,
                                  )
                                  .where(
                                    'co_qr',
                                    isEqualTo: _model.usCodeTextController.text,
                                  ),
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            if (_model.coReferenceInput?.reference != null) {
                              if (FFAppState().scannerCode) {
                                var scannerRecordReference3 =
                                    ScannerRecord.collection.doc();
                                await scannerRecordReference3
                                    .set(createScannerRecordData(
                                  scLiID: widget.liReference,
                                  scUsID: currentUserReference,
                                  scCode: _model.usCodeTextController.text,
                                  scCreatedAt: getCurrentTimestamp,
                                  scId: _model.coReferenceInput?.reference.id,
                                ));
                                _model.active =
                                    ScannerRecord.getDocumentFromData(
                                        createScannerRecordData(
                                          scLiID: widget.liReference,
                                          scUsID: currentUserReference,
                                          scCode:
                                              _model.usCodeTextController.text,
                                          scCreatedAt: getCurrentTimestamp,
                                          scId: _model
                                              .coReferenceInput?.reference.id,
                                        ),
                                        scannerRecordReference3);
                              }

                              context.pushNamed(
                                ComputerDetailsPAGEWidget.routeName,
                                queryParameters: {
                                  'coReference': serializeParam(
                                    _model.coReferenceInput?.reference,
                                    ParamType.DocumentReference,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Not existing computer!',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }
                          } else if (functions.scanCode(
                              _model.usCodeTextController.text, 'SHV')!) {
                            _model.shReferenceInput =
                                await queryShelvesRecordOnce(
                              queryBuilder: (shelvesRecord) => shelvesRecord
                                  .where(
                                    'sh_liID',
                                    isEqualTo: widget.liReference,
                                  )
                                  .where(
                                    'sh_qr',
                                    isEqualTo: _model.usCodeTextController.text,
                                  ),
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            if (_model.shReferenceInput?.reference != null) {
                              context.pushNamed(
                                MaterialslistPAGEWidget.routeName,
                                queryParameters: {
                                  'liReference': serializeParam(
                                    _model.shReferenceInput?.shLiID,
                                    ParamType.DocumentReference,
                                  ),
                                  'shReference': serializeParam(
                                    _model.shReferenceInput?.reference,
                                    ParamType.DocumentReference,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Not existing shelf!',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }
                          } else if (functions.scanCode(
                              _model.usCodeTextController.text, 'TRN')!) {
                            _model.trReferenceInput =
                                await queryTransactionRecordOnce(
                              queryBuilder: (transactionRecord) =>
                                  transactionRecord
                                      .where(
                                        'tr_liID',
                                        isEqualTo: widget.liReference,
                                      )
                                      .where(
                                        'tr_usID',
                                        isEqualTo:
                                            (FFAppState().usLevel == 'USR-5') ||
                                                    (FFAppState().usLevel ==
                                                        'USR-6')
                                                ? currentUserReference
                                                : null,
                                      )
                                      .where(
                                        'tr_qr',
                                        isEqualTo:
                                            _model.usCodeTextController.text,
                                      ),
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            if (_model.trReferenceInput?.reference != null) {
                              if (FFAppState().scannerCode) {
                                await ScannerRecord.collection
                                    .doc()
                                    .set(createScannerRecordData(
                                      scLiID: widget.liReference,
                                      scUsID: currentUserReference,
                                      scCode: _model.usCodeTextController.text,
                                      scCreatedAt: getCurrentTimestamp,
                                      scId:
                                          _model.trReferenceInput?.reference.id,
                                    ));
                              }

                              context.pushNamed(
                                RecieptPAGEWidget.routeName,
                                queryParameters: {
                                  'trReference': serializeParam(
                                    _model.trReferenceInput?.reference,
                                    ParamType.DocumentReference,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Not existing transaction!',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }
                          } else if (functions.scanCode(
                              _model.usCodeTextController.text, 'USR')!) {
                            _model.usReferenceInput =
                                await queryUsersRecordOnce(
                              queryBuilder: (usersRecord) => usersRecord.where(
                                'us_qr',
                                isEqualTo: _model.usCodeTextController.text,
                              ),
                              singleRecord: true,
                            ).then((s) => s.firstOrNull);
                            if (_model.usReferenceInput?.reference != null) {
                              if (FFAppState().scannerCode) {
                                await ScannerRecord.collection
                                    .doc()
                                    .set(createScannerRecordData(
                                      scLiID: widget.liReference,
                                      scUsID: currentUserReference,
                                      scCode: _model.usCodeTextController.text,
                                      scCreatedAt: getCurrentTimestamp,
                                      scId:
                                          _model.usReferenceInput?.reference.id,
                                    ));
                              }

                              context.pushNamed(
                                ProfileDetailsPAGEWidget.routeName,
                                queryParameters: {
                                  'usReference': serializeParam(
                                    _model.usReferenceInput?.reference,
                                    ParamType.DocumentReference,
                                  ),
                                }.withoutNulls,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Not existing user!',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor: valueOrDefault<Color>(
                                    FFAppState().AppColor,
                                    FlutterFlowTheme.of(context).error,
                                  ),
                                ),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Invalid code!',
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                                duration: Duration(milliseconds: 4000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).error,
                              ),
                            );
                          }

                          Navigator.pop(context);

                          safeSetState(() {});
                        },
                        autofocus: false,
                        autofillHints: [AutofillHints.name],
                        textInputAction: TextInputAction.go,
                        obscureText: false,
                        decoration: InputDecoration(
                          labelText: 'Code',
                          labelStyle: FlutterFlowTheme.of(context)
                              .bodySmall
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).f1f4f8,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).primary,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          filled: true,
                          fillColor: FlutterFlowTheme.of(context).f1f4f8,
                          contentPadding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 0.0, 15.0, 0.0),
                        ),
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                        maxLength: 50,
                        maxLengthEnforcement: MaxLengthEnforcement.enforced,
                        buildCounter: (context,
                                {required currentLength,
                                required isFocused,
                                maxLength}) =>
                            null,
                        validator: _model.usCodeTextControllerValidator
                            .asValidator(context),
                      ),
                    ).animateOnPageLoad(
                        animationsMap['textFieldOnPageLoadAnimation']!),
                  ),
                ),
              ].divide(SizedBox(height: 15.0)),
            ),
          ),
        ),
      ),
    );
  }
}
