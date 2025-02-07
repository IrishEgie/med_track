// Automatic FlutterFlow imports
// Imports other custom actions
// Imports custom functions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:open_settings/open_settings.dart';

Future setNotification() async {
  try {
    // Open the battery optimization settings
    await OpenSettings.openNotificationSetting();
  } catch (e) {
    // Handle any errors that might occur
    print("Error opening notification settings: $e");
    rethrow; // Rethrow the error if needed
  }
}
