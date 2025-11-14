import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'flashscreen_c_o_m_p_model.dart';
export 'flashscreen_c_o_m_p_model.dart';

class FlashscreenCOMPWidget extends StatefulWidget {
  const FlashscreenCOMPWidget({super.key});

  @override
  State<FlashscreenCOMPWidget> createState() => _FlashscreenCOMPWidgetState();
}

class _FlashscreenCOMPWidgetState extends State<FlashscreenCOMPWidget> {
  late FlashscreenCOMPModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FlashscreenCOMPModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.7,
          ),
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              'assets/images/LRC_Connect_Pub_FINAL_UPD.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
