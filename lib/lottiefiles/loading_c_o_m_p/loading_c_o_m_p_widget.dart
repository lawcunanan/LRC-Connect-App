import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'loading_c_o_m_p_model.dart';
export 'loading_c_o_m_p_model.dart';

class LoadingCOMPWidget extends StatefulWidget {
  const LoadingCOMPWidget({super.key});

  @override
  State<LoadingCOMPWidget> createState() => _LoadingCOMPWidgetState();
}

class _LoadingCOMPWidgetState extends State<LoadingCOMPWidget> {
  late LoadingCOMPModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoadingCOMPModel());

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
      child: Container(
        decoration: BoxDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/jsons/ViHBwnFcoY.json',
              width: 316.1,
              height: 250.0,
              fit: BoxFit.contain,
              animate: true,
            ),
          ],
        ),
      ),
    );
  }
}
