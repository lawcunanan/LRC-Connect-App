import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'book_c_o_m_p_model.dart';
export 'book_c_o_m_p_model.dart';

class BookCOMPWidget extends StatefulWidget {
  const BookCOMPWidget({super.key});

  @override
  State<BookCOMPWidget> createState() => _BookCOMPWidgetState();
}

class _BookCOMPWidgetState extends State<BookCOMPWidget> {
  late BookCOMPModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BookCOMPModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      'assets/jsons/Animation_-_1745866206162.json',
      width: 200.0,
      height: 200.0,
      fit: BoxFit.contain,
      animate: true,
    );
  }
}
