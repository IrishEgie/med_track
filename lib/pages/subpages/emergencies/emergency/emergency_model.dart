import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/emergency/contact/contact_widget.dart';
import '/components/emergency/create_emergency_contact/create_emergency_contact_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'emergency_widget.dart' show EmergencyWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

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
