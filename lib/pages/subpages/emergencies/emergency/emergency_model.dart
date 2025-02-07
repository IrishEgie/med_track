import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'emergency_widget.dart' show EmergencyWidget;
import 'package:flutter/material.dart';

class EmergencyModel extends FlutterFlowModel<EmergencyWidget> {
  ///  Local state fields for this page.

  List<EmergencyRecord> emergency = [];
  void addToEmergency(EmergencyRecord item) => emergency.add(item);
  void removeFromEmergency(EmergencyRecord item) => emergency.remove(item);
  void removeAtIndexFromEmergency(int index) => emergency.removeAt(index);
  void insertAtIndexInEmergency(int index, EmergencyRecord item) =>
      emergency.insert(index, item);
  void updateEmergencyAtIndex(int index, Function(EmergencyRecord) updateFn) =>
      emergency[index] = updateFn(emergency[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Emergency widget.
  List<EmergencyRecord>? checkEmergencyList;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
