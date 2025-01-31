import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'read_article_model.dart';
export 'read_article_model.dart';

class ReadArticleWidget extends StatefulWidget {
  const ReadArticleWidget({
    super.key,
    required this.image,
    required this.markdown,
  });

  final String? image;
  final String? markdown;

  @override
  State<ReadArticleWidget> createState() => _ReadArticleWidgetState();
}

class _ReadArticleWidgetState extends State<ReadArticleWidget> {
  late ReadArticleModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReadArticleModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
    );
  }
}
