import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

List<String>? convertDoubleToString(List<double> doubleForConversion) {
  // convert the double to a string
  return doubleForConversion
      .map((doubleValue) => doubleValue.toString())
      .toList();
}

double? convertStringToDouble(String stringForConversion) {
  // Convert a single string to a double
  return double.tryParse(stringForConversion);
}

String? locToString(LatLng loc) {
  return '${loc.longitude},${loc.latitude}';
}

String? calculateDistance(
  String? placeLoc,
  LatLng? userLoc,
) {
  // convert any given string of text to a calculable location & distance based on given data & current user location
  if (placeLoc == null || userLoc == null) {
    return null;
  }

  List<String> placeLocList = placeLoc.split(',');
  double placeLat = double.tryParse(placeLocList[0]) ?? 0.0;
  double placeLng = double.tryParse(placeLocList[1]) ?? 0.0;

  double userLat = userLoc.latitude;
  double userLng = userLoc.longitude;

  double distance = math
      .sqrt(math.pow(placeLat - userLat, 2) + math.pow(placeLng - userLng, 2));

  return distance.toStringAsFixed(2);
}

LatLng? doubleTOCoor(
  double lon,
  double lat,
) {
  // Check if either value is null
  if (lon == null || lat == null) return null;

  try {
    // Create a single LatLng object from the double values
    return LatLng(lat, lon);
  } catch (e) {
    print("Error creating LatLng object: $e");
    return null;
  }
}

String? formattedLoc(LatLng? userLoc) {
  if (userLoc != null) {
    // Formatting latitude and longitude to the required precision
    String lat = userLoc.latitude.toStringAsFixed(15); // 15 decimal places
    String lng = userLoc.longitude.toStringAsFixed(15); // 15 decimal places

    // Combine latitude and longitude
    String formattedCoordinates = "$lat,$lng";

    // Convert to UTF-8 encoding
    List<int> utf8EncodedCoordinates = utf8.encode(formattedCoordinates);

    // Optionally return the UTF-8 bytes as a string if needed
    return utf8.decode(utf8EncodedCoordinates);
  }
  return null;
}

List<LatLng>? doubleListTOCoorList(
  List<double> lon,
  List<double> lat,
) {
  // Check if either list is empty
  if (lon.isEmpty || lat.isEmpty) return null;

  // Ensure both lists have the same length
  if (lon.length != lat.length) return null;

  try {
    // Create LatLng objects directly from the double lists
    return List<LatLng>.generate(lon.length, (index) {
      return LatLng(lat[index], lon[index]);
    });
  } catch (e) {
    print("Error creating LatLng objects: $e");
    return null;
  }
}
