import '/components/edu/read_article/read_article_widget.dart';
import '/components/page_card/page_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'articles_model.dart';
export 'articles_model.dart';

class ArticlesWidget extends StatefulWidget {
  const ArticlesWidget({super.key});

  @override
  State<ArticlesWidget> createState() => _ArticlesWidgetState();
}

class _ArticlesWidgetState extends State<ArticlesWidget> {
  late ArticlesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ArticlesModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_left_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 30.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            FFLocalizations.of(context).getText(
              'wfh0y58j' /* Articles */,
            ),
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  fontFamily: 'Outfit',
                  letterSpacing: 0.0,
                ),
          ),
          actions: const [],
          centerTitle: true,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Image.asset(
                      'assets/images/photo-1586769852836-bc069f19e1b6.jpg',
                      width: double.infinity,
                      height: 300.0,
                      fit: BoxFit.cover,
                      alignment: const Alignment(1.0, -1.0),
                    ),
                    Align(
                      alignment: const AlignmentDirectional(1.0, -1.0),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            0.0, 16.0, 16.0, 0.0),
                        child: FlutterFlowIconButton(
                          borderRadius: 24.0,
                          buttonSize: 40.0,
                          fillColor: FlutterFlowTheme.of(context).accent1,
                          icon: Icon(
                            Icons.close_rounded,
                            color: FlutterFlowTheme.of(context).info,
                            size: 24.0,
                          ),
                          onPressed: () async {
                            context.pushNamed('Home');
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      MarkdownBody(
                        data:
                            '''These tips focus on natural and physical remedies to help you take better care of your body. Always consult a healthcare professional for personalized advice, especially if you have existing medical conditions!''',
                        selectable: true,
                        onTapLink: (_, url, __) => launchURL(url!),
                      ),
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Builder(
                              builder: (context) => InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: ReadArticleWidget(
                                            image:
                                                'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/med-track-k207uy/assets/man2sbrij0yg/carolina-heza-zwPYmB1GlNE-unsplash.jpg',
                                            markdown:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'x25u8qia' /* ### **1. Glow Up: Taking Care ... */,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.pageCardModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PageCardWidget(
                                    cardIcon: const Icon(
                                      Icons.brightness_low,
                                      size: 36.0,
                                    ),
                                    cardTitle:
                                        FFLocalizations.of(context).getText(
                                      'v6942wom' /*  Glow Up: Taking Care of Your ... */,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Builder(
                              builder: (context) => InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            const AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: GestureDetector(
                                          onTap: () {
                                            FocusScope.of(dialogContext)
                                                .unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: ReadArticleWidget(
                                            image:
                                                'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/med-track-k207uy/assets/l5b58fxbslul/designecologist-ACt2UZwHsIk-unsplash.jpg',
                                            markdown:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'ug6u0xy1' /* ### **2. Heart Matters: Boosti... */,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.pageCardModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PageCardWidget(
                                    cardIcon: const FaIcon(
                                      FontAwesomeIcons.heartbeat,
                                      size: 36.0,
                                    ),
                                    cardTitle:
                                        FFLocalizations.of(context).getText(
                                      'l6y4xcap' /* Heart Matters: Boosting Your C... */,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 8.0)),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Builder(
                            builder: (context) => InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: const AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: GestureDetector(
                                        onTap: () {
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: ReadArticleWidget(
                                          image:
                                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/med-track-k207uy/assets/25zi9alamk07/sporlab-XiZ7pRvCzro-unsplash.jpg',
                                          markdown: FFLocalizations.of(context)
                                              .getText(
                                            '6zh70dvg' /* ### **3. Joint Joy: Keeping Yo... */,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: wrapWithModel(
                                model: _model.pageCardModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: PageCardWidget(
                                  cardIcon: const FaIcon(
                                    FontAwesomeIcons.bone,
                                    size: 36.0,
                                  ),
                                  cardTitle:
                                      FFLocalizations.of(context).getText(
                                    'q9a159ct' /* Joint Joy: Keeping Your Joints... */,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Builder(
                            builder: (context) => InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await showDialog(
                                  context: context,
                                  builder: (dialogContext) {
                                    return Dialog(
                                      elevation: 0,
                                      insetPadding: EdgeInsets.zero,
                                      backgroundColor: Colors.transparent,
                                      alignment: const AlignmentDirectional(0.0, 0.0)
                                          .resolve(Directionality.of(context)),
                                      child: GestureDetector(
                                        onTap: () {
                                          FocusScope.of(dialogContext)
                                              .unfocus();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        child: ReadArticleWidget(
                                          image:
                                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/med-track-k207uy/assets/b7b2opxuvzp4/nigel-msipa-bKaS5pM4Rak-unsplash.jpg',
                                          markdown: FFLocalizations.of(context)
                                              .getText(
                                            '3vkatgb8' /* ### **4. Muscle Mastery: Build... */,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: wrapWithModel(
                                model: _model.pageCardModel4,
                                updateCallback: () => safeSetState(() {}),
                                child: PageCardWidget(
                                  cardIcon: const Icon(
                                    Icons.surfing,
                                    size: 36.0,
                                  ),
                                  cardTitle:
                                      FFLocalizations.of(context).getText(
                                    'a1286pbc' /* Muscle Mastery: Building and M... */,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ].divide(const SizedBox(width: 8.0)),
                      ),
                      Container(
                        width: double.infinity,
                        height: 100.0,
                        decoration: const BoxDecoration(),
                      ),
                    ].divide(const SizedBox(height: 8.0)),
                  ),
                ),
              ].divide(const SizedBox(height: 16.0)),
            ),
          ),
        ),
      ),
    );
  }
}
