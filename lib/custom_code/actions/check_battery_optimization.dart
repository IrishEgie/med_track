// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/services.dart';
import 'package:android_intent_plus/android_intent.dart'; // For Android-specific intents
import 'package:device_info_plus/device_info_plus.dart'; // To check the platform

Future checkBatteryOptimization() async {
  try {
    // Check if the platform is Android
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

    if (androidInfo.version.sdkInt >= 23) {
      // Battery optimization is available on Android 6.0 (API 23) and above
      final AndroidIntent intent = AndroidIntent(
        action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS',
      );

      // Open the battery optimization settings screen
      await intent.launch();

      print('Opened battery optimization settings');
    } else {
      print('Battery optimization is not supported on this device');
    }
  } catch (e) {
    print('Error in checkBatteryOptimization: $e');
  }
}
