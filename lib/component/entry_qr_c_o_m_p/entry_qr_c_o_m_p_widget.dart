import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'entry_qr_c_o_m_p_model.dart';
export 'entry_qr_c_o_m_p_model.dart';

class EntryQrCOMPWidget extends StatefulWidget {
  const EntryQrCOMPWidget({
    super.key,
    required this.liReference,
    this.usReference,
  });

  final DocumentReference? liReference;
  final DocumentReference? usReference;

  @override
  State<EntryQrCOMPWidget> createState() => _EntryQrCOMPWidgetState();
}

class _EntryQrCOMPWidgetState extends State<EntryQrCOMPWidget>
    with TickerProviderStateMixin {
  late EntryQrCOMPModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EntryQrCOMPModel());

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
                              if (FFAppState().usLevel == 'USR-6') {
                                _model.secureLib = await actions.secureText(
                                  'decrypt',
                                  _model.scanValue,
                                );
                                if (functions.scanCode(
                                    _model.secureLib, 'LIB')!) {
                                  _model.liReference =
                                      await queryLibraryRecordOnce(
                                    queryBuilder: (libraryRecord) =>
                                        libraryRecord.where(
                                      'li_qr',
                                      isEqualTo: _model.secureLib,
                                    ),
                                    singleRecord: true,
                                  ).then((s) => s.firstOrNull);
                                  if (_model.liReference?.reference != null) {
                                    _model.usReferenceFound =
                                        widget.usReference;
                                    _model.liReferenceFound =
                                        _model.liReference?.reference;
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'No matching library record found!',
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
                                      _model.scanValue, 'USR')! &&
                                  (FFAppState().usLevel != 'USR-6')) {
                                _model.usReference = await queryUsersRecordOnce(
                                  queryBuilder: (usersRecord) =>
                                      usersRecord.where(
                                    'us_qr',
                                    isEqualTo: _model.scanValue,
                                  ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.usReference?.reference != null) {
                                  _model.usReferenceFound =
                                      _model.usReference?.reference;
                                  _model.liReferenceFound = widget.liReference;
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'No matching user record found!',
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

                              if ((_model.usReferenceFound != null) &&
                                  (_model.liReferenceFound != null)) {
                                _model.logsFound = await queryLogsRecordOnce(
                                  queryBuilder: (logsRecord) => logsRecord
                                      .where(
                                        'lo_usID',
                                        isEqualTo: _model.usReferenceFound,
                                      )
                                      .where(
                                        'lo_type',
                                        isEqualTo: 'onSite',
                                      )
                                      .where(
                                        'lo_status',
                                        isEqualTo: 'Active',
                                      ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                _model.usDetails =
                                    await UsersRecord.getDocumentOnce(
                                        _model.usReferenceFound!);
                                if (_model.logsFound?.reference != null) {
                                  await _model.logsFound!.reference
                                      .update(createLogsRecordData(
                                    loTimeOut: getCurrentTimestamp,
                                    loStatus: 'Inactive',
                                  ));

                                  await AudittrailRecord.collection
                                      .doc()
                                      .set(createAudittrailRecordData(
                                        auLiID: _model.logsFound?.loLiID,
                                        auActionType: 'Exit',
                                        auStatus: 'Low',
                                        auDescription:
                                            'User \"${_model.usDetails?.usFname} ${_model.usDetails?.usMname} ${_model.usDetails?.usLname}\" (QR: ${_model.usDetails?.usQr})  exited the library via onSite',
                                        auDevice: FFAppState().deviceInfo,
                                        auIpAddress: FFAppState().ipV4,
                                        auCreatedAt: getCurrentTimestamp,
                                        auUsID: currentUserReference,
                                      ));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Successfully exited the library at ${dateTimeFormat("jm", getCurrentTimestamp)}',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor: valueOrDefault<Color>(
                                        FFAppState().AppColor,
                                        FlutterFlowTheme.of(context).tertiary,
                                      ),
                                    ),
                                  );
                                }
                                if ((_model.logsFound?.reference == null) ||
                                    (_model.logsFound?.loLiID !=
                                        _model.liReferenceFound)) {
                                  await LogsRecord.collection
                                      .doc()
                                      .set(createLogsRecordData(
                                        loLiID: _model.liReferenceFound,
                                        loUsID: _model.usReferenceFound,
                                        loType: 'onSite',
                                        loTimeIn: getCurrentTimestamp,
                                        loStatus: 'Active',
                                        loCreatedAt: getCurrentTimestamp,
                                      ));

                                  await AudittrailRecord.collection
                                      .doc()
                                      .set(createAudittrailRecordData(
                                        auLiID: _model.liReferenceFound,
                                        auActionType: 'Entry',
                                        auStatus: 'Low',
                                        auDescription:
                                            'User \"${_model.usDetails?.usFname} ${_model.usDetails?.usMname} ${_model.usDetails?.usLname}\" (QR: ${_model.usDetails?.usQr})  entered the library via onSite',
                                        auDevice: FFAppState().deviceInfo,
                                        auIpAddress: FFAppState().ipV4,
                                        auCreatedAt: getCurrentTimestamp,
                                        auUsID: currentUserReference,
                                      ));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Successfully entered the library at ${dateTimeFormat("jm", getCurrentTimestamp)}',
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor: valueOrDefault<Color>(
                                        FFAppState().AppColor,
                                        FlutterFlowTheme.of(context).tertiary,
                                      ),
                                    ),
                                  );
                                }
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
                          if (_model.usCodeTextController.text != '') {
                            if (FFAppState().usLevel == 'USR-6') {
                              _model.secureLib1 = await actions.secureText(
                                'decrypt',
                                _model.usCodeTextController.text,
                              );
                              if (functions.scanCode(
                                  _model.secureLib1, 'LIB')!) {
                                _model.liReferenceManual =
                                    await queryLibraryRecordOnce(
                                  queryBuilder: (libraryRecord) =>
                                      libraryRecord.where(
                                    'li_qr',
                                    isEqualTo: _model.secureLib1,
                                  ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if (_model.liReferenceManual?.reference !=
                                    null) {
                                  _model.usReferenceFound = widget.usReference;
                                  _model.liReferenceFound =
                                      _model.liReferenceManual?.reference;
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'No matching library record found!',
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
                                    _model.usCodeTextController.text, 'USR')! &&
                                (FFAppState().usLevel != 'USR-6')) {
                              _model.usReferenceManual =
                                  await queryUsersRecordOnce(
                                queryBuilder: (usersRecord) =>
                                    usersRecord.where(
                                  'us_qr',
                                  isEqualTo: _model.usCodeTextController.text,
                                ),
                                singleRecord: true,
                              ).then((s) => s.firstOrNull);
                              if (_model.usReferenceManual?.reference != null) {
                                _model.usReferenceFound =
                                    _model.usReferenceManual?.reference;
                                _model.liReferenceFound = widget.liReference;
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'No matching user record found!',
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

                            if ((_model.usReferenceFound != null) &&
                                (_model.liReferenceFound != null)) {
                              _model.logsManual = await queryLogsRecordOnce(
                                queryBuilder: (logsRecord) => logsRecord
                                    .where(
                                      'lo_usID',
                                      isEqualTo: _model.usReferenceFound,
                                    )
                                    .where(
                                      'lo_type',
                                      isEqualTo: 'onSite',
                                    )
                                    .where(
                                      'lo_status',
                                      isEqualTo: 'Active',
                                    ),
                                singleRecord: true,
                              ).then((s) => s.firstOrNull);
                              _model.usDetails1 =
                                  await UsersRecord.getDocumentOnce(
                                      _model.usReferenceFound!);
                              if (_model.logsManual?.reference != null) {
                                await _model.logsManual!.reference
                                    .update(createLogsRecordData(
                                  loTimeOut: getCurrentTimestamp,
                                  loStatus: 'Inactive',
                                ));

                                await AudittrailRecord.collection
                                    .doc()
                                    .set(createAudittrailRecordData(
                                      auLiID: _model.logsManual?.loLiID,
                                      auActionType: 'Exit',
                                      auStatus: 'Low',
                                      auDescription:
                                          'User \"${_model.usDetails1?.usFname} ${_model.usDetails1?.usMname} ${_model.usDetails1?.usLname}\" (QR: ${_model.usDetails1?.usQr})  exited the library via onSite',
                                      auDevice: FFAppState().deviceInfo,
                                      auIpAddress: FFAppState().ipV4,
                                      auCreatedAt: getCurrentTimestamp,
                                      auUsID: currentUserReference,
                                    ));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Successfully exited the library at ${dateTimeFormat("jm", getCurrentTimestamp)}',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor: valueOrDefault<Color>(
                                      FFAppState().AppColor,
                                      FlutterFlowTheme.of(context).tertiary,
                                    ),
                                  ),
                                );
                              }
                              if ((_model.logsManual?.reference == null) ||
                                  (_model.logsManual?.loLiID !=
                                      _model.liReferenceFound)) {
                                await LogsRecord.collection
                                    .doc()
                                    .set(createLogsRecordData(
                                      loLiID: _model.liReferenceFound,
                                      loUsID: _model.usReferenceFound,
                                      loType: 'onSite',
                                      loTimeIn: getCurrentTimestamp,
                                      loStatus: 'Active',
                                      loCreatedAt: getCurrentTimestamp,
                                    ));

                                await AudittrailRecord.collection
                                    .doc()
                                    .set(createAudittrailRecordData(
                                      auLiID: _model.liReferenceFound,
                                      auActionType: 'Entry',
                                      auStatus: 'Low',
                                      auDescription:
                                          'User \"${_model.usDetails1?.usFname} ${_model.usDetails1?.usMname} ${_model.usDetails1?.usLname}\" (QR: ${_model.usDetails1?.usQr})  entered the library via onSite',
                                      auDevice: FFAppState().deviceInfo,
                                      auIpAddress: FFAppState().ipV4,
                                      auCreatedAt: getCurrentTimestamp,
                                      auUsID: currentUserReference,
                                    ));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Successfully entered the library at ${dateTimeFormat("jm", getCurrentTimestamp)}',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor: valueOrDefault<Color>(
                                      FFAppState().AppColor,
                                      FlutterFlowTheme.of(context).tertiary,
                                    ),
                                  ),
                                );
                              }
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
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
                        autofocus: false,
                        autofillHints: [AutofillHints.name],
                        textInputAction: TextInputAction.go,
                        obscureText: false,
                        decoration: InputDecoration(
                          labelText: valueOrDefault<String>(
                            (FFAppState().usLevel == 'USR-6') ||
                                    (FFAppState().usLevel == 'USR-5')
                                ? 'Enter Library Qr Code'
                                : 'Enter User Qr Code',
                            'Enter Library Qr Code',
                          ),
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
