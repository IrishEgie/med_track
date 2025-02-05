import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'med_ask_widget.dart' show MedAskWidget;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedAskModel extends FlutterFlowModel<MedAskWidget> {
  ///  Local state fields for this component.

  bool? isMoreOptions = false;

  ///  State fields for stateful widgets in this component.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for MedName widget.
  FocusNode? medNameFocusNode;
  TextEditingController? medNameTextController;
  String? Function(BuildContext, String?)? medNameTextControllerValidator;
  String? _medNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9pwunylj' /* Medication name is required */,
      );
    }

    return null;
  }

  // State field(s) for Dosage widget.
  FocusNode? dosageFocusNode;
  TextEditingController? dosageTextController;
  String? Function(BuildContext, String?)? dosageTextControllerValidator;
  String? _dosageTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'r2p7qper' /* Please input the prescribed am... */,
      );
    }

    return null;
  }

  // State field(s) for UnitDD widget.
  String? unitDDValue;
  FormFieldController<String>? unitDDValueController;
  DateTime? datePicked1;
  // State field(s) for FrequencyRB widget.
  FormFieldController<String>? frequencyRBValueController;
  // State field(s) for Switch widget.
  bool? switchValue;
  // State field(s) for IntervalDD widget.
  String? intervalDDValue;
  FormFieldController<String>? intervalDDValueController;
  DateTime? datePicked2;
  // Stores action output result for [Custom Action - scheduleReminder] action in Button widget.
  String? schedMed;

  @override
  void initState(BuildContext context) {
    medNameTextControllerValidator = _medNameTextControllerValidator;
    dosageTextControllerValidator = _dosageTextControllerValidator;
  }

  @override
  void dispose() {
    medNameFocusNode?.dispose();
    medNameTextController?.dispose();

    dosageFocusNode?.dispose();
    dosageTextController?.dispose();
  }

  /// Additional helper methods.
  String? get frequencyRBValue => frequencyRBValueController?.value;
}
