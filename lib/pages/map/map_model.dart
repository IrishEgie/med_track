import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/map/location_card/location_card_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_place_picker.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/place.dart';
import 'dart:io';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'map_widget.dart' show MapWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MapModel extends FlutterFlowModel<MapWidget> {
  ///  Local state fields for this page.

  List<LatLng> nearbyHealthLoc = [];
  void addToNearbyHealthLoc(LatLng item) => nearbyHealthLoc.add(item);
  void removeFromNearbyHealthLoc(LatLng item) => nearbyHealthLoc.remove(item);
  void removeAtIndexFromNearbyHealthLoc(int index) =>
      nearbyHealthLoc.removeAt(index);
  void insertAtIndexInNearbyHealthLoc(int index, LatLng item) =>
      nearbyHealthLoc.insert(index, item);
  void updateNearbyHealthLocAtIndex(int index, Function(LatLng) updateFn) =>
      nearbyHealthLoc[index] = updateFn(nearbyHealthLoc[index]);

  List<PropertiesStruct> nearbyHealthPlace = [];
  void addToNearbyHealthPlace(PropertiesStruct item) =>
      nearbyHealthPlace.add(item);
  void removeFromNearbyHealthPlace(PropertiesStruct item) =>
      nearbyHealthPlace.remove(item);
  void removeAtIndexFromNearbyHealthPlace(int index) =>
      nearbyHealthPlace.removeAt(index);
  void insertAtIndexInNearbyHealthPlace(int index, PropertiesStruct item) =>
      nearbyHealthPlace.insert(index, item);
  void updateNearbyHealthPlaceAtIndex(
          int index, Function(PropertiesStruct) updateFn) =>
      nearbyHealthPlace[index] = updateFn(nearbyHealthPlace[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Nearby search)] action in Map widget.
  ApiCallResponse? near;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
