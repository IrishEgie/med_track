import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'auth_user_info_form_widget.dart' show AuthUserInfoFormWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AuthUserInfoFormModel extends FlutterFlowModel<AuthUserInfoFormWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for FullName widget.
  FocusNode? fullNameFocusNode;
  TextEditingController? fullNameTextController;
  String? Function(BuildContext, String?)? fullNameTextControllerValidator;
  // State field(s) for Age widget.
  FocusNode? ageFocusNode;
  TextEditingController? ageTextController;
  String? Function(BuildContext, String?)? ageTextControllerValidator;
  // State field(s) for SexChoiceChips widget.
  FormFieldController<List<String>>? sexChoiceChipsValueController;
  String? get sexChoiceChipsValue =>
      sexChoiceChipsValueController?.value?.firstOrNull;
  set sexChoiceChipsValue(String? val) {
    sexChoiceChipsValueController?.value = val != null ? [val] : [];
    debugLogWidgetClass(this);
  }

  // State field(s) for Weight widget.
  FocusNode? weightFocusNode;
  TextEditingController? weightTextController;
  String? Function(BuildContext, String?)? weightTextControllerValidator;
  // State field(s) for Height widget.
  FocusNode? heightFocusNode;
  TextEditingController? heightTextController;
  String? Function(BuildContext, String?)? heightTextControllerValidator;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    fullNameFocusNode?.dispose();
    fullNameTextController?.dispose();

    ageFocusNode?.dispose();
    ageTextController?.dispose();

    weightFocusNode?.dispose();
    weightTextController?.dispose();

    heightFocusNode?.dispose();
    heightTextController?.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'onSubmit': debugSerializeParam(
            widget?.onSubmit,
            ParamType.Action,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=AuthUserInfoForm',
            searchReference:
                'reference=SlYKEgoIb25TdWJtaXQSBmJnZDNseXIECBUgAXo6VGhpcyBhY3Rpb24gaXMgZXhlY3V0ZWQgYWZ0ZXIgcGFzc2luZyB0aGUgYWN0aW9uIHBhcmFtZXRlclAAWghvblN1Ym1pdA==',
            name: 'Future Function()',
            nullable: true,
          )
        }.withoutNulls,
        widgetStates: {
          'fullNameText': debugSerializeParam(
            fullNameTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=AuthUserInfoForm',
            name: 'String',
            nullable: true,
          ),
          'ageText': debugSerializeParam(
            ageTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=AuthUserInfoForm',
            name: 'String',
            nullable: true,
          ),
          'sexChoiceChipsValue': debugSerializeParam(
            sexChoiceChipsValue,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=AuthUserInfoForm',
            name: 'String',
            nullable: true,
          ),
          'weightText': debugSerializeParam(
            weightTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=AuthUserInfoForm',
            name: 'String',
            nullable: true,
          ),
          'heightText': debugSerializeParam(
            heightTextController?.text,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=AuthUserInfoForm',
            name: 'String',
            nullable: true,
          )
        },
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/med-track-k207uy/tab=uiBuilder&page=AuthUserInfoForm',
        searchReference:
            'reference=OhBBdXRoVXNlckluZm9Gb3JtUABaEEF1dGhVc2VySW5mb0Zvcm0=',
        widgetClassName: 'AuthUserInfoForm',
      );
}
