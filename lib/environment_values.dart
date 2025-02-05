import 'dart:convert';
import 'package:flutter/services.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFDevEnvironmentValues {
  static const String currentEnvironment = 'Development';
  static const String environmentValuesPath =
      'assets/environment_values/environment.json';

  static final FFDevEnvironmentValues _instance =
      FFDevEnvironmentValues._internal();

  factory FFDevEnvironmentValues() {
    return _instance;
  }

  FFDevEnvironmentValues._internal();

  Future<void> initialize() async {
    try {
      final String response =
          await rootBundle.loadString(environmentValuesPath);
      final data = await json.decode(response);
      _mapKeyIOS = data['mapKeyIOS'];
      _mapKeyAndroid = data['mapKeyAndroid'];
      _mapKeyWeb = data['mapKeyWeb'];
      _geoApifyPlaces = data['geoApifyPlaces'];
    } catch (e) {
      print('Error loading environment values: $e');
    }
  }

  String _mapKeyIOS = '';
  String get mapKeyIOS => _mapKeyIOS;

  String _mapKeyAndroid = '';
  String get mapKeyAndroid => _mapKeyAndroid;

  String _mapKeyWeb = '';
  String get mapKeyWeb => _mapKeyWeb;

  String _geoApifyPlaces = '';
  String get geoApifyPlaces => _geoApifyPlaces;
}
