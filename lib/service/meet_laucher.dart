import 'package:flutter/services.dart';

class MeetLauncher {
  static const platform = MethodChannel('com.edu.teacher.trenet.vn/launcher');

  static Future<void> openMeet(String meetingUrl) async {
    try {
      await platform.invokeMethod('openMeet', {"url": meetingUrl});
    } on PlatformException catch (e) {
      print("Failed to open Google Meet: ${e.message}");
    }
  }
}
