import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'emergency_widget.dart' show EmergencyWidget;
import 'package:flutter/material.dart';

class EmergencyModel extends FlutterFlowModel<EmergencyWidget> {
  ///  Local state fields for this page.

  List<EmergencyRecord> contacts = [];
  void addToContacts(EmergencyRecord item) => contacts.add(item);
  void removeFromContacts(EmergencyRecord item) => contacts.remove(item);
  void removeAtIndexFromContacts(int index) => contacts.removeAt(index);
  void insertAtIndexInContacts(int index, EmergencyRecord item) =>
      contacts.insert(index, item);
  void updateContactsAtIndex(int index, Function(EmergencyRecord) updateFn) =>
      contacts[index] = updateFn(contacts[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Emergency widget.
  List<EmergencyRecord>? queryContacts;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
