import '/components/page_card/page_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'articles_widget.dart' show ArticlesWidget;
import 'package:flutter/material.dart';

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
