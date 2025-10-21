import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:kmk/core/di/injections.dart';
import 'package:kmk/core/services/local_notification_service.dart';
import 'package:kmk/firebase_options.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

class FirebaseMessagingService {
  final _messaging = FirebaseMessaging.instance;

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      log('User granted provisional permission');
    } else {
      log('User declined or has not accepted permission');
    }
  }

  Future<void> initFCM() async {
    // Request permissiion
    await _requestPermission();

    try {
      // Get fcm token
      final token = await _getToken();
      log('fcm token: $token');

      // Set background handler
      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);

      // Set foreground handler
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        log('Got a message whilst in the foreground!');
        log('Message contained a notification: ${message.notification}');
        injection<LocalNotificationService>().showNotification(message);
      });
    } catch (e) {
      log('Error initializing FCM: $e');
    }
  }

  Future<String?> _getToken() async => await _messaging.getToken();
}
