import '/backend/backend.dart';
import '/components/med/med_details_tile/med_details_tile_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'med_details_widget.dart' show MedDetailsWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class MedDetailsModel extends FlutterFlowModel<MedDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for MedDetailsTile component.
  late MedDetailsTileModel medDetailsTileModel1;
  // Model for MedDetailsTile component.
  late MedDetailsTileModel medDetailsTileModel2;

  @override
  void initState(BuildContext context) {
    medDetailsTileModel1 = createModel(context, () => MedDetailsTileModel());
    medDetailsTileModel2 = createModel(context, () => MedDetailsTileModel());
  }

  @override
  void dispose() {
    medDetailsTileModel1.dispose();
    medDetailsTileModel2.dispose();
  }
}
