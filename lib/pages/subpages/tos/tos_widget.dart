import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tos_model.dart';
export 'tos_model.dart';

class TosWidget extends StatefulWidget {
  const TosWidget({super.key});

  static String routeName = 'Tos';
  static String routePath = '/tos';

  @override
  State<TosWidget> createState() => _TosWidgetState();
}

class _TosWidgetState extends State<TosWidget> {
  late TosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TosModel());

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
            fillColor: Colors.transparent,
            icon: Icon(
              Icons.arrow_left_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 30.0,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: Text(
            FFLocalizations.of(context).getText(
              'j1z4z7uk' /* Terms of Service */,
            ),
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  font: GoogleFonts.outfit(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(-1.0, -1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'pa5ck7dl' /* MedTrack Terms of Service */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    font: GoogleFonts.outfit(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'k6pp6tl3' /* Last Updated: February 7, 2025 */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .override(
                                    font: GoogleFonts.manrope(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Divider(
                          thickness: 2.0,
                          color: FlutterFlowTheme.of(context).alternate,
                        ),
                        Expanded(
                          child: MarkdownBody(
                            data:
                                '''\n## 1. Introduction\n\nWelcome to MedTrack (\"the App\"), developed by Irish Egie Arao in association with Pixelwave Softworks. By downloading, installing, or using MedTrack, you agree to be bound by these Terms of Service (\"Terms\").\n\n## 2. Acceptance of Terms\n\nBy accessing or using MedTrack, you acknowledge that you have read, understood, and agree to be bound by these Terms. If you do not agree to these Terms, please do not use the App.\n\n## 3. Description of Service\n\nMedTrack is a healthcare management Android application that provides:\n- Medication tracking and reminders\n- Health education resources\n- Emergency assistance features\n- Clinic and pharmacy location services\n\n## 4. User Registration and Account Security\n\n4.1. You are responsible for maintaining the confidentiality of your app data.\n\n4.2. You must immediately notify us of any security concerns.\n\n## 5. Privacy and Data Protection\n\n5.1. Your privacy is important to us. Our collection and use of personal information is governed by our Privacy Policy.\n\n5.2. We implement reasonable security measures to protect your data through Google Firebase services.\n\n5.3. Data is stored anonymously and will be discarded upon app uninstallation.\n\n## 6. Medical Disclaimer\n\n6.1. MedTrack is not a substitute for professional medical advice, diagnosis, or treatment.\n\n6.2. The App is designed to support, not replace, the relationship between you and your healthcare providers.\n\n6.3. Never disregard professional medical advice or delay seeking it because of information provided through the App.\n\n## 7. User Responsibilities\n\n7.1. You agree to:\n- Use the App as intended\n- Not misuse or abuse the reminder systems\n- Not attempt to breach the App\'s security\n\n7.2. You acknowledge that medication management ultimately remains your responsibility.\n\n## 8. Limitations of Liability\n\n8.1. MedTrack is provided \"as is\" and \"as available\" without warranties of any kind.\n\n8.2. We are not liable for:\n- Missed medications or appointments\n- Technical issues affecting reminders\n- Data loss or security breaches beyond our control\n- Decisions made based on App information\n\n## 9. Intellectual Property\n\n9.1. All content and functionality in the App is protected by intellectual property rights owned by Irish Egie Arao and Pixelwave Softworks.\n\n9.2. You may not copy, modify, distribute, or reverse engineer any aspect of the App.\n\n## 10. Termination\n\n10.1. We reserve the right to terminate or suspend your access to MedTrack at any time for violations of these Terms.\n\n10.2. You may terminate your usage at any time by uninstalling the App.\n\n## 11. Changes to Service and Terms\n\n11.1. We reserve the right to modify or discontinue the App at any time.\n\n11.2. We may update these Terms at any time. Continued use of the App constitutes acceptance of modified Terms.\n\n## 12. Emergency Services\n\n12.1. While the App provides emergency contact features, it is not an emergency response service.\n\n12.2. In case of medical emergency, contact emergency services directly.\n\n## 13. Contact Information\n\nFor questions about these Terms, contact us at:\nEmail: pixelwavesoftworks@gmail.com\n\n## 14. Governing Law\n\nThese Terms shall be governed by and construed in accordance with the laws of the Philippines, without regard to its conflict of law provisions.\n\n## 15. Severability\n\nIf any provision of these Terms is found to be unenforceable, the remaining provisions will remain in effect.''',
                            selectable: true,
                            onTapLink: (_, url, __) => launchURL(url!),
                          ),
                        ),
                        Divider(
                          thickness: 2.0,
                          color: FlutterFlowTheme.of(context).alternate,
                        ),
                      ].divide(SizedBox(height: 24.0)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
