import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:talker/talker.dart';

import 'Core/Internal/si.dart';
import 'feature/app/app.dart' show MyApp;

Future<void> main() async {
    WidgetsFlutterBinding.ensureInitialized();

    configureDependencies();
    final talker = Talker();
    getIt.registerSingleton<Talker>(talker);

    try {
      await Permission.locationWhenInUse.request();
    } catch (e) {
      talker.error('Permission error: $e');
    }

    runApp(const MyApp());
  }












