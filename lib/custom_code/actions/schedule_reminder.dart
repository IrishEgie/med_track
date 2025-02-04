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

Future<String> scheduleReminder(
  DateTime? startTime,
  DateTime? endTime,
  String? frequency,
  double? intervalHours,
  String? name,
  String? dosage,
  String? unit,
) async {
  // Validate inputs
  if (startTime == null || endTime == null || intervalHours == null) {
    return "Error: Missing required arguments.";
  }

  // Ensure startTime is in the future
  if (startTime.isBefore(DateTime.now())) {
    return "Error: startTime must be in the future.";
  }

  // Ensure endTime is after startTime
  if (endTime.isBefore(startTime)) {
    return "Error: endTime must be after startTime.";
  }

  // Calculate the duration between startTime and endTime
  final duration = endTime.difference(startTime);

  // Calculate the number of reminders based on intervalHours
  final numberOfReminders = duration.inHours ~/ intervalHours;

  // Schedule reminders
  for (int i = 0; i < numberOfReminders; i++) {
    final reminderTime =
        startTime.add(Duration(hours: (i * intervalHours).toInt()));

    // Register a one-off task for each reminder
    Workmanager().registerOneOffTask(
      "reminder_task_$i", // Unique task name
      "reminderTask", // Task type (matches the callbackDispatcher)
      initialDelay:
          reminderTime.difference(DateTime.now()), // Delay until reminderTime
      inputData: <String, dynamic>{
        "taskId": i,
        "name": name,
        "dosage": dosage,
        "unit": unit,
        "interval": intervalHours,
        "startTime": startTime.toIso8601String(),
        "endTime": endTime.toIso8601String(),
        "reminderTime": reminderTime.toIso8601String(),
      },
    );
  }

  return "Scheduled reminders successfully!";
}
