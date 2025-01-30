import '/components/header_bar/header_bar_widget.dart';
import '/components/page_card/page_card_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'edu_widget.dart' show EduWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EduModel extends FlutterFlowModel<EduWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HeaderBar component.
  late HeaderBarModel headerBarModel;
  // Model for PageCard component.
  late PageCardModel pageCardModel1;
  // Model for PageCard component.
  late PageCardModel pageCardModel2;

  final Map<String, DebugDataField> debugGeneratorVariables = {};
  final Map<String, DebugDataField> debugBackendQueries = {};
  final Map<String, FlutterFlowModel> widgetBuilderComponents = {};
  @override
  void initState(BuildContext context) {
    headerBarModel = createModel(context, () => HeaderBarModel());
    pageCardModel1 = createModel(context, () => PageCardModel());
    pageCardModel2 = createModel(context, () => PageCardModel());

    debugLogWidgetClass(this);
  }

  @override
  void dispose() {
    headerBarModel.dispose();
    pageCardModel1.dispose();
    pageCardModel2.dispose();
  }

  @override
  WidgetClassDebugData toWidgetClassDebugData() => WidgetClassDebugData(
        generatorVariables: debugGeneratorVariables,
        backendQueries: debugBackendQueries,
        componentStates: {
          'headerBarModel (HeaderBar)':
              headerBarModel?.toWidgetClassDebugData(),
          'pageCardModel1 (PageCard)': pageCardModel1?.toWidgetClassDebugData(),
          'pageCardModel2 (PageCard)': pageCardModel2?.toWidgetClassDebugData(),
          ...widgetBuilderComponents.map(
            (key, value) => MapEntry(
              key,
              value.toWidgetClassDebugData(),
            ),
          ),
        }.withoutNulls,
        link:
            'https://app.flutterflow.io/project/med-track-k207uy/tab=uiBuilder&page=Edu',
        searchReference: 'reference=OgNFZHVQAVoDRWR1',
        widgetClassName: 'Edu',
      );
}
