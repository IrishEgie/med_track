import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'create_emergency_contact_widget.dart' show CreateEmergencyContactWidget;
import 'package:flutter/material.dart';

class CreateEmergencyContactModel
    extends FlutterFlowModel<CreateEmergencyContactWidget> {
  ///  Local state fields for this component.

  FFUploadedFile? uploadedImage;

  FFUploadedFile? updateImage;

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadContactImage = false;
  FFUploadedFile uploadedLocalFile_uploadContactImage =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for phone widget.
  FocusNode? phoneFocusNode;
  TextEditingController? phoneTextController;
  String? Function(BuildContext, String?)? phoneTextControllerValidator;
  bool isDataUploading_updateMediFbStor = false;
  FFUploadedFile uploadedLocalFile_updateMediFbStor =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_updateMediFbStor = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  EmergencyRecord? updateContact;
  bool isDataUploading_uploadMediFbStor = false;
  FFUploadedFile uploadedLocalFile_uploadMediFbStor =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadMediFbStor = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  EmergencyRecord? newContact;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    phoneFocusNode?.dispose();
    phoneTextController?.dispose();
  }
}
