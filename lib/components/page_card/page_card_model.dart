import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'page_card_widget.dart' show PageCardWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PageCardModel extends FlutterFlowModel<PageCardWidget> {
  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        widgetParameters: {
          'fillColor': debugSerializeParam(
            widget?.fillColor,
            ParamType.Color,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=PageCard',
            searchReference:
                'reference=SiUKEwoJZmlsbENvbG9yEgYwb2pmcnkqCBoGCLv3+v0PcgQIFiABUABaCWZpbGxDb2xvcg==',
            name: 'Color',
            nullable: false,
          ),
          'cardIcon': debugSerializeParam(
            widget?.cardIcon,
            ParamType.Widget,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=PageCard',
            searchReference:
                'reference=Sh4KEgoIY2FyZEljb24SBnVweWRxZnIICAsgASoCMAJQAFoIY2FyZEljb24=',
            name: 'Widget',
            nullable: true,
          ),
          'cardTitle': debugSerializeParam(
            widget?.cardTitle,
            ParamType.String,
            link:
                'https://app.flutterflow.io/project/med-track-k207uy?tab=uiBuilder&page=PageCard',
            searchReference:
                'reference=SikKEwoJY2FyZFRpdGxlEgY2YWhxdTQqDBIKQ2FyZCBUaXRsZXIECAMgAVAAWgljYXJkVGl0bGU=',
            name: 'String',
            nullable: false,
          )
        }.withoutNulls,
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
            'https://app.flutterflow.io/project/med-track-k207uy/tab=uiBuilder&page=PageCard',
        searchReference: 'reference=OghQYWdlQ2FyZFAAWghQYWdlQ2FyZA==',
        widgetClassName: 'PageCard',
      );
}
