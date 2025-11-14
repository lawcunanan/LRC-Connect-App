import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/component/alert_c_o_m_p/alert_c_o_m_p_widget.dart';
import '/component/associated_library_c_o_m_p/associated_library_c_o_m_p_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'auth_page_model.dart';
export 'auth_page_model.dart';

class AuthPageWidget extends StatefulWidget {
  const AuthPageWidget({super.key});

  static String routeName = 'authPage';
  static String routePath = '/authPage';

  @override
  State<AuthPageWidget> createState() => _AuthPageWidgetState();
}

class _AuthPageWidgetState extends State<AuthPageWidget>
    with TickerProviderStateMixin {
  late AuthPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (currentUserReference != null) {
        if (valueOrDefault(currentUserDocument?.usType, '') != 'Super Admin') {
          if (valueOrDefault(currentUserDocument?.usType, '') == 'Personnel') {
            await showModalBottomSheet(
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              enableDrag: false,
              useSafeArea: true,
              context: context,
              builder: (context) {
                return WebViewAware(
                  child: GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    child: Padding(
                      padding: MediaQuery.viewInsetsOf(context),
                      child: AssociatedLibraryCOMPWidget(
                        usReference: currentUserReference!,
                      ),
                    ),
                  ),
                );
              },
            ).then((value) => safeSetState(() {}));

            context.pushNamed(
              HomePAGEWidget.routeName,
              extra: <String, dynamic>{
                kTransitionInfoKey: TransitionInfo(
                  hasTransition: true,
                  transitionType: PageTransitionType.fade,
                  duration: Duration(milliseconds: 300),
                ),
              },
            );
          } else {
            _model.liDetails = await LibraryRecord.getDocumentOnce(
                currentUserDocument!.usLiID!);
            if (_model.liDetails?.liStatus == 'Active') {
              FFAppState().liReference = currentUserDocument?.usLiID;
              FFAppState().usType =
                  valueOrDefault(currentUserDocument?.usType, '');
              FFAppState().usLevel =
                  valueOrDefault(currentUserDocument?.usLevel, '');
              _model.loReference = await queryLogsRecordOnce(
                queryBuilder: (logsRecord) => logsRecord
                    .where(
                      'lo_usID',
                      isEqualTo: currentUserReference,
                    )
                    .where(
                      'lo_type',
                      isEqualTo: 'onApp',
                    )
                    .where(
                      'lo_status',
                      isEqualTo: 'Active',
                    ),
                singleRecord: true,
              ).then((s) => s.firstOrNull);
              if ((_model.loReference?.reference == null) &&
                  !FFAppState().hasInserted) {
                FFAppState().hasInserted = true;
                safeSetState(() {});

                await LogsRecord.collection.doc().set(createLogsRecordData(
                      loLiID: FFAppState().liReference,
                      loUsID: currentUserReference,
                      loType: 'onApp',
                      loTimeIn: getCurrentTimestamp,
                      loStatus: 'Active',
                      loCreatedAt: getCurrentTimestamp,
                    ));

                await AudittrailRecord.collection
                    .doc()
                    .set(createAudittrailRecordData(
                      auLiID: FFAppState().liReference,
                      auActionType: 'Entry',
                      auStatus: 'Low',
                      auDescription:
                          'User \"${valueOrDefault(currentUserDocument?.usFname, '')} ${valueOrDefault(currentUserDocument?.usMname, '')} ${valueOrDefault(currentUserDocument?.usLname, '')}\" (QR: ${valueOrDefault(currentUserDocument?.usQr, '')})  entered the library via onApp',
                      auDevice: FFAppState().deviceInfo,
                      auIpAddress: FFAppState().ipV4,
                      auCreatedAt: getCurrentTimestamp,
                      auUsID: currentUserReference,
                    ));
              }

              context.pushNamed(
                HomePAGEWidget.routeName,
                extra: <String, dynamic>{
                  kTransitionInfoKey: TransitionInfo(
                    hasTransition: true,
                    transitionType: PageTransitionType.fade,
                    duration: Duration(milliseconds: 300),
                  ),
                },
              );
            } else {
              await showModalBottomSheet(
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                useSafeArea: true,
                context: context,
                builder: (context) {
                  return WebViewAware(
                    child: GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      child: Padding(
                        padding: MediaQuery.viewInsetsOf(context),
                        child: AlertCOMPWidget(
                          title: 'Library Deactivation Notice',
                          subtitle:
                              'Your associated library, \'${_model.liDetails?.liName}\' has been deactivated.',
                        ),
                      ),
                    ),
                  );
                },
              ).then((value) => safeSetState(() {}));
            }
          }
        } else {
          FFAppState().liReference = currentUserDocument?.usLiID;
          FFAppState().usType = valueOrDefault(currentUserDocument?.usType, '');
          FFAppState().usLevel =
              valueOrDefault(currentUserDocument?.usLevel, '');

          context.pushNamed(
            SuperadminPAGEWidget.routeName,
            extra: <String, dynamic>{
              kTransitionInfoKey: TransitionInfo(
                hasTransition: true,
                transitionType: PageTransitionType.fade,
                duration: Duration(milliseconds: 300),
              ),
            },
          );
        }
      } else {
        context.pushNamed(
          SigninPAGEWidget.routeName,
          extra: <String, dynamic>{
            kTransitionInfoKey: TransitionInfo(
              hasTransition: true,
              transitionType: PageTransitionType.fade,
              duration: Duration(milliseconds: 300),
            ),
          },
        );
      }
    });

    animationsMap.addAll({
      'imageOnPageLoadAnimation': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1020.0.ms,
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
        backgroundColor: Colors.white,
        body: Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  valueOrDefault<Color>(
                    FFAppState().AppColor,
                    FlutterFlowTheme.of(context).tertiary,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.17, -1.0),
                end: AlignmentDirectional(-0.17, 1.0),
              ),
            ),
            child: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'assets/images/sassssa.png',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  alignment: Alignment(0.0, 0.0),
                ),
              ).animateOnPageLoad(animationsMap['imageOnPageLoadAnimation']!),
            ),
          ),
        ),
      ),
    );
  }
}
