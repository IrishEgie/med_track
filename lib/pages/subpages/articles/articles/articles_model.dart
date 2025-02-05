import '/components/page_card/page_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'articles_widget.dart' show ArticlesWidget;
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ArticlesModel extends FlutterFlowModel<ArticlesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PageCard component.
  late PageCardModel pageCardModel1;
  // Model for PageCard component.
  late PageCardModel pageCardModel2;
  // Model for PageCard component.
  late PageCardModel pageCardModel3;
  // Model for PageCard component.
  late PageCardModel pageCardModel4;

  @override
  void initState(BuildContext context) {
    pageCardModel1 = createModel(context, () => PageCardModel());
    pageCardModel2 = createModel(context, () => PageCardModel());
    pageCardModel3 = createModel(context, () => PageCardModel());
    pageCardModel4 = createModel(context, () => PageCardModel());
  }

  @override
  void dispose() {
    pageCardModel1.dispose();
    pageCardModel2.dispose();
    pageCardModel3.dispose();
    pageCardModel4.dispose();
  }
}
