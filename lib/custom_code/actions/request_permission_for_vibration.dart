// Automatic FlutterFlow imports
// Imports other custom actions
// Imports custom functions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:permission_handler/permission_handler.dart'; // Import the permission handler package

Future requestPermissionForVibration() async {
  // Request permission for vibration
  PermissionStatus status = await Permission.notification
      .request(); // Use Permission.notification for vibration in some cases
  if (status.isGranted) {
    print('Vibration permission granted');
  } else {
    print('Vibration permission denied');
  }
}
