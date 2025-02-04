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

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:vibration/vibration.dart';

Future triggerNotif(
  String name,
  String dosage,
  String unit,
  double? interval,
  DateTime? startTime,
  DateTime? endTime,
  DateTime? reminderTime,
  DateTime? nextReminderTime,
) async {
  try {
    // Initialize the FlutterLocalNotificationsPlugin
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    // Configure initialization settings for Android and iOS
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings(
            '@mipmap/ic_launcher'); // Use your app's launcher icon

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    // Initialize the plugin
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Check if this is the last reminder
    final bool isLastReminder = nextReminderTime == null ||
        nextReminderTime.isAfter(endTime!) ||
        nextReminderTime.isAtSameMomentAs(endTime!);

    // Format the notification message
    String notificationMessage = '''
⏰ Medication Reminder ⏰

💊 Time for your medication! 💊

🏷️ **Name:** $name
⚖️ **Dosage:** $dosage $unit
⏰ **Interval:** ${interval?.toStringAsFixed(1)} hours
🕒 **Start Time:** ${startTime?.toString()}
🕒 **Next reminder:** ${nextReminderTime?.toString()}
🕔 **End Time:** ${endTime?.toString()}
''';

    // Add a humorous message for the last reminder
    if (isLastReminder) {
      notificationMessage += '''

🎉 **This is your last reminder!** 🎉
You made it! Time to celebrate! 🥳
Now go conquer the world! 🌍
''';
    } else {
      notificationMessage += '''

Don't forget to take care of yourself! 🌟
''';
    }

    // Configure the notification channel for Android
    final AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'medication_reminder_channel', // Channel ID
      'Medication Reminders', // Channel name
      channelDescription:
          'Channel for medication reminders', // Channel description
      importance: Importance.max, // High importance for notifications
      priority: Priority.high, // High priority
      showWhen: true, // Show the time when the notification was displayed
      styleInformation:
          BigTextStyleInformation(notificationMessage), // Use Big Text Style
    );

    // Configure the notification details for iOS
    final DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails();

    // Configure the notification details for both Android and iOS
    final NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    // Display the notification
    await flutterLocalNotificationsPlugin.show(
      0, // Notification ID (unique for each notification)
      'Medication Reminder', // Notification title
      notificationMessage, // Notification body
      platformChannelSpecifics, // Platform-specific details
      payload: 'medication_reminder', // Optional payload
    );

    // Trigger strong haptic feedback
    if (await Vibration.hasVibrator() ?? false) {
      await Vibration.vibrate(
          duration: 500, amplitude: 255); // Strong vibration
    }

    print("Notification triggered: $notificationMessage");
  } catch (e) {
    print("Error in triggerNotif: $e");
  }
}
