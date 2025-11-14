import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'library_resources_model.dart';
export 'library_resources_model.dart';

class LibraryResourcesWidget extends StatefulWidget {
  const LibraryResourcesWidget({
    super.key,
    required this.liDetails,
  });

  final LibraryRecord? liDetails;

  @override
  State<LibraryResourcesWidget> createState() => _LibraryResourcesWidgetState();
}

class _LibraryResourcesWidgetState extends State<LibraryResourcesWidget> {
  late LibraryResourcesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LibraryResourcesModel());

    _model.switchValue1 = widget.liDetails!.liResources.material;
    _model.switchValue2 = widget.liDetails!.liResources.discussion;
    _model.switchValue3 = widget.liDetails!.liResources.computer;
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
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 45.0,
                        height: 45.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).tertiary,
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Icon(
                          Icons.menu_book_outlined,
                          color: Colors.white,
                          size: 20.0,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Material',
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
                            Text(
                              valueOrDefault<String>(
                                widget.liDetails!.liResources.material
                                    ? 'Inactive'
                                    : 'Active',
                                'Inactive',
                              ),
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
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Switch.adaptive(
                        value: _model.switchValue1!,
                        onChanged: (newValue) async {
                          safeSetState(() => _model.switchValue1 = newValue);
                          if (newValue) {
                            await widget.liDetails!.reference
                                .update(createLibraryRecordData(
                              liResources: updateLiResourcesStruct(
                                LiResourcesStruct(
                                  material: true,
                                ),
                                clearUnsetFields: false,
                              ),
                            ));

                            await AudittrailRecord.collection
                                .doc()
                                .set(createAudittrailRecordData(
                                  auLiID: widget.liDetails?.reference,
                                  auActionType: 'Update',
                                  auStatus: 'Medium',
                                  auDescription:
                                      'Updated the status of Material resource Material to Active.',
                                  auDevice: FFAppState().deviceInfo,
                                  auIpAddress: FFAppState().ipV4,
                                  auCreatedAt: getCurrentTimestamp,
                                  auUsID: currentUserReference,
                                ));
                            Navigator.pop(context);
                          } else {
                            await widget.liDetails!.reference
                                .update(createLibraryRecordData(
                              liResources: updateLiResourcesStruct(
                                LiResourcesStruct(
                                  material: false,
                                ),
                                clearUnsetFields: false,
                              ),
                            ));

                            await AudittrailRecord.collection
                                .doc()
                                .set(createAudittrailRecordData(
                                  auLiID: widget.liDetails?.reference,
                                  auActionType: 'Update',
                                  auStatus: 'Medium',
                                  auDescription:
                                      'Updated the status of Material resource Material to Inactive.',
                                  auDevice: FFAppState().deviceInfo,
                                  auIpAddress: FFAppState().ipV4,
                                  auCreatedAt: getCurrentTimestamp,
                                  auUsID: currentUserReference,
                                ));
                            Navigator.pop(context);
                          }
                        },
                        activeColor: FlutterFlowTheme.of(context).success,
                        activeTrackColor:
                            FlutterFlowTheme.of(context).alternate,
                        inactiveTrackColor:
                            FlutterFlowTheme.of(context).alternate,
                        inactiveThumbColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                    ].divide(SizedBox(width: 15.0)),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 45.0,
                        height: 45.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).secondary,
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Icon(
                          Icons.groups_2_outlined,
                          color: Colors.white,
                          size: 20.0,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Discussion Room',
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
                            Text(
                              valueOrDefault<String>(
                                widget.liDetails!.liResources.discussion
                                    ? 'Inactive'
                                    : 'Active',
                                'Inactive',
                              ),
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
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Switch.adaptive(
                        value: _model.switchValue2!,
                        onChanged: (newValue) async {
                          safeSetState(() => _model.switchValue2 = newValue);
                          if (newValue) {
                            await widget.liDetails!.reference
                                .update(createLibraryRecordData(
                              liResources: updateLiResourcesStruct(
                                LiResourcesStruct(
                                  discussion: true,
                                ),
                                clearUnsetFields: false,
                              ),
                            ));

                            await AudittrailRecord.collection
                                .doc()
                                .set(createAudittrailRecordData(
                                  auLiID: widget.liDetails?.reference,
                                  auActionType: 'Update',
                                  auStatus: 'Medium',
                                  auDescription:
                                      'Updated the status of Discussion Room resource Material to Active.',
                                  auDevice: FFAppState().deviceInfo,
                                  auIpAddress: FFAppState().ipV4,
                                  auCreatedAt: getCurrentTimestamp,
                                  auUsID: currentUserReference,
                                ));
                            Navigator.pop(context);
                          } else {
                            await widget.liDetails!.reference
                                .update(createLibraryRecordData(
                              liResources: updateLiResourcesStruct(
                                LiResourcesStruct(
                                  discussion: false,
                                ),
                                clearUnsetFields: false,
                              ),
                            ));

                            await AudittrailRecord.collection
                                .doc()
                                .set(createAudittrailRecordData(
                                  auLiID: widget.liDetails?.reference,
                                  auActionType: 'Update',
                                  auStatus: 'Medium',
                                  auDescription:
                                      'Updated the status of Discussion Room  resource Material to Inactive.',
                                  auDevice: FFAppState().deviceInfo,
                                  auIpAddress: FFAppState().ipV4,
                                  auCreatedAt: getCurrentTimestamp,
                                  auUsID: currentUserReference,
                                ));
                            Navigator.pop(context);
                          }
                        },
                        activeColor: FlutterFlowTheme.of(context).success,
                        activeTrackColor:
                            FlutterFlowTheme.of(context).alternate,
                        inactiveTrackColor:
                            FlutterFlowTheme.of(context).alternate,
                        inactiveThumbColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                    ].divide(SizedBox(width: 15.0)),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 45.0,
                        height: 45.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).warning,
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Icon(
                          Icons.computer_sharp,
                          color: Colors.white,
                          size: 20.0,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Computer',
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
                            Text(
                              valueOrDefault<String>(
                                widget.liDetails!.liResources.computer
                                    ? 'Inactive'
                                    : 'Active',
                                'Inactive',
                              ),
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
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Switch.adaptive(
                        value: _model.switchValue3!,
                        onChanged: (newValue) async {
                          safeSetState(() => _model.switchValue3 = newValue);
                          if (newValue) {
                            await widget.liDetails!.reference
                                .update(createLibraryRecordData(
                              liResources: updateLiResourcesStruct(
                                LiResourcesStruct(
                                  computer: true,
                                ),
                                clearUnsetFields: false,
                              ),
                            ));

                            await AudittrailRecord.collection
                                .doc()
                                .set(createAudittrailRecordData(
                                  auLiID: widget.liDetails?.reference,
                                  auActionType: 'Update',
                                  auStatus: 'Medium',
                                  auDescription:
                                      'Updated the status of Computer resource Material to Active.',
                                  auDevice: FFAppState().deviceInfo,
                                  auIpAddress: FFAppState().ipV4,
                                  auCreatedAt: getCurrentTimestamp,
                                  auUsID: currentUserReference,
                                ));
                            Navigator.pop(context);
                          } else {
                            await widget.liDetails!.reference
                                .update(createLibraryRecordData(
                              liResources: updateLiResourcesStruct(
                                LiResourcesStruct(
                                  computer: false,
                                ),
                                clearUnsetFields: false,
                              ),
                            ));

                            await AudittrailRecord.collection
                                .doc()
                                .set(createAudittrailRecordData(
                                  auLiID: widget.liDetails?.reference,
                                  auActionType: 'Update',
                                  auStatus: 'Medium',
                                  auDescription:
                                      'Updated the status of Computer resource Material to Inactive.',
                                  auDevice: FFAppState().deviceInfo,
                                  auIpAddress: FFAppState().ipV4,
                                  auCreatedAt: getCurrentTimestamp,
                                  auUsID: currentUserReference,
                                ));
                            Navigator.pop(context);
                          }
                        },
                        activeColor: FlutterFlowTheme.of(context).success,
                        activeTrackColor:
                            FlutterFlowTheme.of(context).alternate,
                        inactiveTrackColor:
                            FlutterFlowTheme.of(context).alternate,
                        inactiveThumbColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                    ].divide(SizedBox(width: 15.0)),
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
