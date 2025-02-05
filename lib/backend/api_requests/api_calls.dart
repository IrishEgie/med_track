import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class NearbySearchCall {
  static Future<ApiCallResponse> call({
    String? lonLat = '',
    String? apiKey,
    int? limit,
  }) async {
    apiKey ??= FFDevEnvironmentValues().geoApifyPlaces;

    return ApiManager.instance.makeApiCall(
      callName: 'Nearby search',
      apiUrl:
          'https://api.geoapify.com/v2/places?categories=building.healthcare,healthcare.clinic_or_praxis,healthcare.pharmacy&filter=geometry:739ef359e3d9d75c626a4e7c5622efe9&bias=proximity:${lonLat}&limit=20&apiKey=${apiKey}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? geoCoor(dynamic response) => getJsonField(
        response,
        r'''$.features[:].geometry.coordinates''',
        true,
      ) as List?;
  static List<double>? lon(dynamic response) => (getJsonField(
        response,
        r'''$.features[:].properties.lon''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<double>(x))
          .withoutNulls
          .toList();
  static List<double>? lat(dynamic response) => (getJsonField(
        response,
        r'''$.features[:].properties.lat''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<double>(x))
          .withoutNulls
          .toList();
  static List<int>? distance(dynamic response) => (getJsonField(
        response,
        r'''$.features[:].properties.distance''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? address(dynamic response) => (getJsonField(
        response,
        r'''$.features[:].properties.formatted''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? addLine1(dynamic response) => (getJsonField(
        response,
        r'''$.features[:].properties.address_line1''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List? properties(dynamic response) => getJsonField(
        response,
        r'''$.features[:].properties''',
        true,
      ) as List?;
  static List<String>? amenity(dynamic response) => (getJsonField(
        response,
        r'''$.features[:].properties.datasource.raw.amenity''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
