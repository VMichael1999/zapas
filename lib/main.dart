import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zapas/app.dart';
import 'package:zapas/core/di/injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  configureDependencies();
  runApp(const ZapasApp());
}
