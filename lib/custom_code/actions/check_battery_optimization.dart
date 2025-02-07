// Automatic FlutterFlow imports
// Imports other custom actions
// Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:android_intent_plus/android_intent.dart'; // For Android-specific intents
import 'package:device_info_plus/device_info_plus.dart'; // To check the platform

Future checkBatteryOptimization(BuildContext context) async {
  try {
    // Check if the platform is Android
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

    if (androidInfo.version.sdkInt >= 23) {
      // Show a dialog box to the user
      bool? userAgreed = await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Battery Optimization 🛠️'),
            content: const Text(
              'To ensure your medication reminders work reliably, '
              'please set battery optimization to "Unrestricted" for this app. Simply search for MedTrack in the battery optimization settings. '
              'This will prevent the system from stopping the app in the background.\n\n'
              'Shall we take you to the settings? 😊',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false), // Cancel
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true), // Agree
                child: const Text('Open Settings'),
              ),
            ],
          );
        },
      );

      // If the user agrees, open the battery optimization settings
      if (userAgreed == true) {
        const AndroidIntent intent = AndroidIntent(
          action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS',
        );
        await intent.launch();
        print('Opened battery optimization settings');
      } else {
        print('User canceled the action');
      }
    } else {
      print('Battery optimization is not supported on this device');
    }
  } catch (e) {
    print('Error in checkBatteryOptimization: $e');
  }
}
