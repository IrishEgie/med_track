import '/components/auth_page/med_ask/med_ask_widget.dart';
import '/components/header_bar/header_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'med_widget.dart' show MedWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedModel extends FlutterFlowModel<MedWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HeaderBar component.
  late HeaderBarModel headerBarModel;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    headerBarModel = createModel(context, () => HeaderBarModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    headerBarModel.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'headerBarModel (HeaderBar)':
              headerBarModel?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/med-track-k207uy/tab=uiBuilder&page=Med',
        searchReference: 'reference=OgNNZWRQAVoDTWVk',
        widgetClassName: 'Med',
      );
}
