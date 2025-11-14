import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:lottie/lottie.dart';
import 'successfully_c_o_m_p_model.dart';
export 'successfully_c_o_m_p_model.dart';

class SuccessfullyCOMPWidget extends StatefulWidget {
  const SuccessfullyCOMPWidget({
    super.key,
    required this.action,
  });

  final Future Function()? action;

  @override
  State<SuccessfullyCOMPWidget> createState() => _SuccessfullyCOMPWidgetState();
}

class _SuccessfullyCOMPWidgetState extends State<SuccessfullyCOMPWidget> {
  late SuccessfullyCOMPModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SuccessfullyCOMPModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await widget.action?.call();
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
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        decoration: BoxDecoration(),
        child: Lottie.asset(
          'assets/jsons/Animation_-_1745864897369.json',
          width: 316.1,
          height: 250.0,
          fit: BoxFit.contain,
          animate: true,
        ),
      ),
    );
  }
}
