import '/components/med/med_card/med_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'med_widget.dart' show MedWidget;
import 'package:flutter/material.dart';

class MedModel extends FlutterFlowModel<MedWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for MedCard component.
  late MedCardModel medCardModel;

  @override
  void initState(BuildContext context) {
    medCardModel = createModel(context, () => MedCardModel());
  }

  @override
  void dispose() {
    medCardModel.dispose();
  }
}
