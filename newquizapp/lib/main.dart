import 'package:flutter/foundation.dart'; // for kReleaseMode
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart'; // ✅ added
import 'routes.dart';
import 'theme.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // ✅ Only enabled in debug/profile mode
      builder: (context) => const QuizMasterApp(),
    ),
  );
}

class QuizMasterApp extends StatelessWidget {
  const QuizMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuizMaster',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: Routes.splash,
      onGenerateRoute: Routes.onGenerateRoute,
      debugShowCheckedModeBanner: false,

      // ✅ Device Preview integration
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: (context, child) {
        // ✅ Combine your ScrollConfiguration with DevicePreview.appBuilder
        return DevicePreview.appBuilder(
          context,
          ScrollConfiguration(
            behavior: const ScrollBehavior(),
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
