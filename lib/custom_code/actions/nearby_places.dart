// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:http/http.dart' as http; // For making HTTP requests
import 'dart:convert'; // Import this for JSON decoding

Future<List<LatLng>> nearbyPlaces(
  String? key,
  String? radius,
  String? keyword,
  String? type,
  LatLng latLng,
) async {
  // Input validation
  if (key == null || key.isEmpty) {
    throw Exception('API key cannot be null or empty');
  }

  // URL encode parameters to handle special characters
  final encodedKeyword = Uri.encodeComponent(keyword ?? '');
  final encodedType = Uri.encodeComponent(type ?? '');

  // Build URL using Uri.https for proper encoding
  final uri =
      Uri.https('maps.googleapis.com', '/maps/api/place/nearbysearch/json', {
    'location': '${latLng.latitude},${latLng.longitude}',
    'radius': radius ?? '10000',
    'keyword': encodedKeyword,
    'type': encodedType,
    'key': key,
  });

  try {
    // Add headers to specify content type
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    // Make the HTTP GET request with headers
    final response = await http.get(uri, headers: headers);

    // Check if the request was successful (status code 200)
    if (response.statusCode == 200) {
      // Decode the JSON response
      final Map<String, dynamic> data = json.decode(response.body);

      // Check the status field in the response
      if (data['status'] != 'OK') {
        throw Exception('API returned error status: ${data['status']}');
      }

      // Check if the 'results' key is in the response
      if (data['results'] != null) {
        // List to store coordinates (LatLng) of nearby places
        List<LatLng> coordinates = [];

        // Loop through the places and extract the coordinates
        for (var place in data['results']) {
          if (place['geometry'] != null &&
              place['geometry']['location'] != null) {
            double lat = place['geometry']['location']['lat'];
            double lng = place['geometry']['location']['lng'];
            coordinates.add(LatLng(lat, lng));
          }
        }
        return coordinates;
      }
      return [];
    } else {
      throw Exception('Failed to load places: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow; // Rethrow the error for better error handling upstream
  }
}
