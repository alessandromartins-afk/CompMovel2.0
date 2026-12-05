import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('Push em background: ${message.messageId}');
}
class NotificationService {
  StreamSubscription<RemoteMessage>? foreground, opened;
  Future<String?> start(void Function(RemoteMessage) onMessage, void Function(RemoteMessage) onOpen) async {
    foreground = FirebaseMessaging.onMessage.listen(onMessage);
    opened = FirebaseMessaging.onMessageOpenedApp.listen(onOpen);
    final initial = await FirebaseMessaging.instance.getInitialMessage();
    if (initial != null) onOpen(initial);
    await FirebaseMessaging.instance.requestPermission();
    return FirebaseMessaging.instance.getToken();
  }
  void dispose() { foreground?.cancel(); opened?.cancel(); }
}
