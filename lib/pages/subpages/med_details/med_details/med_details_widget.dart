import '/backend/backend.dart';
import '/components/med/med_details_tile/med_details_tile_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'med_details_model.dart';
export 'med_details_model.dart';

class MedDetailsWidget extends StatefulWidget {
  const MedDetailsWidget({
    super.key,
    required this.medName,
    required this.dosage,
    required this.unit,
    required this.frequency,
    this.interval,
    required this.startTime,
    this.endTime,
    this.medDetailDoc,
  });

  final String? medName;
  final int? dosage;
  final String? unit;
  final String? frequency;
  final double? interval;
  final DateTime? startTime;
  final DateTime? endTime;
  final MedicationRecord? medDetailDoc;

  static String routeName = 'MedDetails';
  static String routePath = '/medDetails';

  @override
  State<MedDetailsWidget> createState() => _MedDetailsWidgetState();
}

class _MedDetailsWidgetState extends State<MedDetailsWidget> {
  late MedDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MedDetailsModel());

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
              'ytcp6vaq' /* Medication Details */,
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
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                child: ListView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  children: [
                    wrapWithModel(
                      model: _model.medDetailsTileModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: MedDetailsTileWidget(
                        tileTitle: widget.medName!,
                        tileSubtitle:
                            '${widget.dosage?.toString()} ${widget.unit}',
                        tileIcon: FaIcon(
                          FontAwesomeIcons.pills,
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                    wrapWithModel(
                      model: _model.medDetailsTileModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: MedDetailsTileWidget(
                        tileTitle: FFLocalizations.of(context).getText(
                          'cj4ze9pe' /* Medication Schedule */,
                        ),
                        tileSubtitle:
                            '${widget.frequency} - Every ${widget.interval?.toString()} hours -${dateTimeFormat(
                          "d/M h:mm a",
                          widget.startTime,
                          locale: FFLocalizations.of(context).languageCode,
                        )} End date/time - ${dateTimeFormat(
                          "d/M h:mm a",
                          widget.endTime,
                          locale: FFLocalizations.of(context).languageCode,
                        )}',
                        tileIcon: Icon(
                          Icons.calendar_month_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
              ),
              FFButtonWidget(
                onPressed: () async {
                  var confirmDialogResponse = await showDialog<bool>(
                        context: context,
                        builder: (alertDialogContext) {
                          return WebViewAware(
                            child: AlertDialog(
                              title: Text('Delete Reminder?'),
                              content: Text(
                                  'Are you sure you want to delete this reminder?🥺 It’s like saying goodbye to a tiny helper! 💊✨ Double-check before it’s gone forever!'),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(alertDialogContext, false),
                                  child: Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(alertDialogContext, true),
                                  child: Text('Confirm'),
                                ),
                              ],
                            ),
                          );
                        },
                      ) ??
                      false;
                  if (confirmDialogResponse) {
                    await widget.medDetailDoc!.reference.delete();

                    context.goNamed(MedWidget.routeName);

                    return;
                  } else {
                    Navigator.pop(context);
                    return;
                  }
                },
                text: FFLocalizations.of(context).getText(
                  'gk73omvi' /* Delete medication */,
                ),
                options: FFButtonOptions(
                  height: 40.0,
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).error,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        font: GoogleFonts.manrope(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                        color: Colors.white,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleSmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleSmall.fontStyle,
                      ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}
