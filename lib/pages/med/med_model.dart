import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'med_widget.dart' show MedWidget;
import 'package:flutter/material.dart';

class MedModel extends FlutterFlowModel<MedWidget> {
  ///  Local state fields for this page.

  bool isMedListEmpty = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Med widget.
  List<MedicationRecord>? checkMedList;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
