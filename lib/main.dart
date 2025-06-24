import 'package:flutter/material.dart';
import 'package:kmk/app.dart';
import 'package:kmk/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  runApp(const App());
}
