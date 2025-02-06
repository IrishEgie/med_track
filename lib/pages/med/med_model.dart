import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/med/med_ask/med_ask_widget.dart';
import '/components/med/med_card/med_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'med_widget.dart' show MedWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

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
