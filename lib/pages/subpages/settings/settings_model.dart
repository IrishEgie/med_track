import '/components/settings/light/light_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Switch widget.
  bool? switchValue;
  // Model for light component.
  late LightModel lightModel;
  // State field(s) for sysLang widget.
  String? sysLangValue;
  FormFieldController<String>? sysLangValueController;

  @override
  void initState(BuildContext context) {
    lightModel = createModel(context, () => LightModel());
  }

  @override
  void dispose() {
    lightModel.dispose();
  }
}
