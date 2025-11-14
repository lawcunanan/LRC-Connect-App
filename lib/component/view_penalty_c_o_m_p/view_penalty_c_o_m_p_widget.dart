import '/backend/backend.dart';
import '/component/penalty_details_c_o_m_p/penalty_details_c_o_m_p_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/lottiefiles/book_c_o_m_p/book_c_o_m_p_widget.dart';
import '/lottiefiles/loading_c_o_m_p/loading_c_o_m_p_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'view_penalty_c_o_m_p_model.dart';
export 'view_penalty_c_o_m_p_model.dart';

class ViewPenaltyCOMPWidget extends StatefulWidget {
  const ViewPenaltyCOMPWidget({
    super.key,
    this.usReference,
    this.liReference,
  });

  final DocumentReference? usReference;
  final DocumentReference? liReference;

  @override
  State<ViewPenaltyCOMPWidget> createState() => _ViewPenaltyCOMPWidgetState();
}

class _ViewPenaltyCOMPWidgetState extends State<ViewPenaltyCOMPWidget>
    with TickerProviderStateMixin {
  late ViewPenaltyCOMPModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ViewPenaltyCOMPModel());

    _model.tabBarController = TabController(
      vsync: this,
      length: 3,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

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
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  Icons.report_problem_rounded,
                                  color: Color(0xFFD51717),
                                  size: 24.0,
                                ),
                                Text(
                                  'Penalty Details',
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                            Text(
                              'Includes active, resolved, and waived records.',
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
                      Expanded(
                        child: StreamBuilder<List<ReportRecord>>(
                          stream: queryReportRecord(
                            queryBuilder: (reportRecord) => reportRecord
                                .where(
                                  're_usID',
                                  isEqualTo: widget.usReference,
                                )
                                .where(
                                  're_status',
                                  isEqualTo: valueOrDefault<String>(
                                            () {
                                              if (_model.tabBarCurrentIndex ==
                                                  0) {
                                                return 'Active';
                                              } else if (_model
                                                      .tabBarCurrentIndex ==
                                                  1) {
                                                return 'Settled';
                                              } else {
                                                return 'Waived';
                                              }
                                            }(),
                                            'Active',
                                          ) !=
                                          ''
                                      ? valueOrDefault<String>(
                                          () {
                                            if (_model.tabBarCurrentIndex ==
                                                0) {
                                              return 'Active';
                                            } else if (_model
                                                    .tabBarCurrentIndex ==
                                                1) {
                                              return 'Settled';
                                            } else {
                                              return 'Waived';
                                            }
                                          }(),
                                          'Active',
                                        )
                                      : null,
                                )
                                .where(
                                  're_liID',
                                  isEqualTo: widget.liReference,
                                )
                                .orderBy('re_createdAt', descending: true),
                          ),
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: LoadingCOMPWidget(),
                              );
                            }
                            List<ReportRecord> containerReportRecordList =
                                snapshot.data!;

                            return Container(
                              child: Column(
                                children: [
                                  Align(
                                    alignment: Alignment(0.0, 0),
                                    child: TabBar(
                                      labelColor: valueOrDefault<Color>(
                                        FFAppState().AppColor,
                                        FlutterFlowTheme.of(context).tertiary,
                                      ),
                                      unselectedLabelColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
                                      labelStyle: FlutterFlowTheme.of(context)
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
                                      unselectedLabelStyle: FlutterFlowTheme.of(
                                              context)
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
                                      indicatorColor: valueOrDefault<Color>(
                                        FFAppState().AppColor,
                                        FlutterFlowTheme.of(context).tertiary,
                                      ),
                                      tabs: [
                                        Tab(
                                          text: 'Active',
                                        ),
                                        Tab(
                                          text: 'Settled',
                                        ),
                                        Tab(
                                          text: 'Waived',
                                        ),
                                      ],
                                      controller: _model.tabBarController,
                                      onTap: (i) async {
                                        [
                                          () async {},
                                          () async {},
                                          () async {}
                                        ][i]();
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: TabBarView(
                                      controller: _model.tabBarController,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 15.0, 0.0, 0.0),
                                          child: Builder(
                                            builder: (context) {
                                              final activeList =
                                                  containerReportRecordList
                                                      .map((e) => e)
                                                      .toList();
                                              if (activeList.isEmpty) {
                                                return Center(
                                                  child: BookCOMPWidget(),
                                                );
                                              }

                                              return ListView.separated(
                                                padding: EdgeInsets.fromLTRB(
                                                  0,
                                                  0,
                                                  0,
                                                  20.0,
                                                ),
                                                shrinkWrap: true,
                                                scrollDirection: Axis.vertical,
                                                itemCount: activeList.length,
                                                separatorBuilder: (_, __) =>
                                                    SizedBox(height: 30.0),
                                                itemBuilder:
                                                    (context, activeListIndex) {
                                                  final activeListItem =
                                                      activeList[
                                                          activeListIndex];
                                                  return wrapWithModel(
                                                    model: _model
                                                        .penaltyDetailsCOMPModels1
                                                        .getModel(
                                                      activeListItem
                                                          .reference.id,
                                                      activeListIndex,
                                                    ),
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child:
                                                        PenaltyDetailsCOMPWidget(
                                                      key: Key(
                                                        'Key4n6_${activeListItem.reference.id}',
                                                      ),
                                                      reDetails: activeListItem,
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 15.0, 0.0, 0.0),
                                          child: Builder(
                                            builder: (context) {
                                              final historyList =
                                                  containerReportRecordList
                                                      .map((e) => e)
                                                      .toList();
                                              if (historyList.isEmpty) {
                                                return Center(
                                                  child: BookCOMPWidget(),
                                                );
                                              }

                                              return ListView.separated(
                                                padding: EdgeInsets.fromLTRB(
                                                  0,
                                                  0,
                                                  0,
                                                  20.0,
                                                ),
                                                shrinkWrap: true,
                                                scrollDirection: Axis.vertical,
                                                itemCount: historyList.length,
                                                separatorBuilder: (_, __) =>
                                                    SizedBox(height: 30.0),
                                                itemBuilder: (context,
                                                    historyListIndex) {
                                                  final historyListItem =
                                                      historyList[
                                                          historyListIndex];
                                                  return wrapWithModel(
                                                    model: _model
                                                        .penaltyDetailsCOMPModels2
                                                        .getModel(
                                                      historyListItem
                                                          .reference.id,
                                                      historyListIndex,
                                                    ),
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child:
                                                        PenaltyDetailsCOMPWidget(
                                                      key: Key(
                                                        'Keydwu_${historyListItem.reference.id}',
                                                      ),
                                                      reDetails:
                                                          historyListItem,
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 15.0, 0.0, 0.0),
                                          child: Builder(
                                            builder: (context) {
                                              final waivedList =
                                                  containerReportRecordList
                                                      .map((e) => e)
                                                      .toList();
                                              if (waivedList.isEmpty) {
                                                return Center(
                                                  child: BookCOMPWidget(),
                                                );
                                              }

                                              return ListView.separated(
                                                padding: EdgeInsets.fromLTRB(
                                                  0,
                                                  0,
                                                  0,
                                                  20.0,
                                                ),
                                                shrinkWrap: true,
                                                scrollDirection: Axis.vertical,
                                                itemCount: waivedList.length,
                                                separatorBuilder: (_, __) =>
                                                    SizedBox(height: 30.0),
                                                itemBuilder:
                                                    (context, waivedListIndex) {
                                                  final waivedListItem =
                                                      waivedList[
                                                          waivedListIndex];
                                                  return wrapWithModel(
                                                    model: _model
                                                        .penaltyDetailsCOMPModels3
                                                        .getModel(
                                                      waivedListItem
                                                          .reference.id,
                                                      waivedListIndex,
                                                    ),
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child:
                                                        PenaltyDetailsCOMPWidget(
                                                      key: Key(
                                                        'Keyrch_${waivedListItem.reference.id}',
                                                      ),
                                                      reDetails: waivedListItem,
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ].divide(SizedBox(height: 15.0)),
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
