import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app.dart';
import 'core/di/injections.dart';
import 'core/observers/bloc_observer.dart';
import 'core/services/firebase_messaging_service.dart';
import 'core/services/hive_service.dart';
import 'core/services/local_notification_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Init firebase crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  // Init hive
  await HiveService.init();

  /// Init dependency injection
  await initDependencies();

  // Init local notification
  await injection<LocalNotificationService>().init();

  // Init fcm
  await injection<FirebaseMessagingService>().initFCM();

  /// Observe bloc state
  Bloc.observer = Observer();

  // Set device orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    DevicePreview(
      // enabled: !kReleaseMode ,
      enabled: false,
      builder: (context) => ScreenUtilInit(
        designSize: const Size(402, 875),
        minTextAdapt: true,
        builder: (context, child) => const App(),
      ),
    ),
  );
}
