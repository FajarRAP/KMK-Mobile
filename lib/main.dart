import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app.dart';
import 'core/services/hive_service.dart';
import 'injections.dart';
import 'observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init hive
  await HiveService.init();

  /// Init dependency injection
  await initDependencies();

  /// Observe bloc state
  Bloc.observer = Observer();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => ScreenUtilInit(
        designSize: const Size(402, 875),
        minTextAdapt: true,
        builder: (context, child) => const App(),
      ),
    ),
  );
}
