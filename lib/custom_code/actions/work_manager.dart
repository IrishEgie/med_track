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

import 'package:workmanager/workmanager.dart';

Future workManager() async {
  // Initialize Workmanager
  Workmanager().initialize(
    callbackDispatcher, // The top-level callback function
    isInDebugMode: false, // Set to false in production
  );

  print("Workmanager initialized successfully!");
}

// CallbackDispatcher for Workmanager
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      // Check if the task is a reminder task
      if (task == 'reminderTask') {
        // Extract the reminder details from inputData
        final name = inputData?['name'] as String?;
        final dosage = inputData?['dosage'] as String?;
        final unit = inputData?['unit'] as String?;
        final interval = inputData?['interval'] as double?;
        final startTime = inputData?['startTime'] != null
            ? DateTime.parse(inputData?['startTime'] as String)
            : null;
        final endTime = inputData?['endTime'] != null
            ? DateTime.parse(inputData?['endTime'] as String)
            : null;
        final reminderTime = inputData?['reminderTime'] != null
            ? DateTime.parse(inputData?['reminderTime'] as String)
            : null;

        // Calculate the next reminder time
        final nextReminderTime =
            reminderTime?.add(Duration(hours: interval?.toInt() ?? 0));

        // Trigger the notification with the extracted details
        await triggerNotif(
          name ?? 'Unknown Medication',
          dosage ?? 'Unknown Dosage',
          unit ?? 'Unknown Unit',
          interval,
          startTime,
          endTime,
          reminderTime,
          nextReminderTime,
        );
      }

      return Future.value(true); // Task completed successfully
    } catch (err) {
      print("Error in task execution: $err");
      return Future.value(false); // Task failed
    }
  });
}
