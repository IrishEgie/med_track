import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'map_widget.dart' show MapWidget;
import 'package:flutter/material.dart';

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
  FFPlace placePickerValue = const FFPlace();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
