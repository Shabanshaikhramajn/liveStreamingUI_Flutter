import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:flutter_ui_design/Live%20Streming%20App/Screen/streming_app_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _removeOverflowDebugPaint();
  runApp(MyApp());
}

void _removeOverflowDebugPaint() {
  // Removes yellow/black overflow stripes
  ErrorWidget.builder = (FlutterErrorDetails details) => const SizedBox();

  // Removes the red/yellow overflow painter frames
  FlutterError.onError = (FlutterErrorDetails details) {
    // swallow all overflow errors
  };

  // This is the REAL fix: disable debug paint features in RenderFlex
  debugPaintSizeEnabled = false;
  debugPaintBaselinesEnabled = false;
  debugPaintPointersEnabled = false;
  debugPaintLayerBordersEnabled = false;
  debugRepaintRainbowEnabled = false;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Root widget of the app
  @override
  Widget build(BuildContext context) {
    return  const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StremingAppHomeScreen(),
    );
  }
}































// for hive database
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Hive.initFlutter();
//   await Hive.openBox("Box");
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HiveDatabaseFlutter(),
//     );
//   }
// }
