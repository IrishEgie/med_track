import '/components/med/med_details_tile/med_details_tile_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'med_details_widget.dart' show MedDetailsWidget;
import 'package:flutter/material.dart';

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
