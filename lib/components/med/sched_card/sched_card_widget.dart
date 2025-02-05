import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sched_card_model.dart';
export 'sched_card_model.dart';

class SchedCardWidget extends StatefulWidget {
  const SchedCardWidget({
    super.key,
    required this.sched,
    required this.schedSub,
  });

  final String? sched;
  final String? schedSub;

  @override
  State<SchedCardWidget> createState() => _SchedCardWidgetState();
}

class _SchedCardWidgetState extends State<SchedCardWidget> {
  late SchedCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SchedCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
