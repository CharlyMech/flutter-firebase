import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'src/views/sample_item_details_view.dart';
import 'src/views/sample_item_list_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Sample crash for clashlytics
  FirebaseCrashlytics.instance.crash();

  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  await analytics.logEvent(
    name: 'testeo',
    parameters: {'ts': DateTime.now().toIso8601String()},
  );
  runApp(const MyApp());
}

/// The root application widget.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Provide a restorationScopeId to allow the Navigator to restore its state.
      restorationScopeId: 'app',

      // Application title
      title: 'Flutter Firebase',

      // Define the light theme for the app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      // Define the dark theme for the app
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      // Use system theme mode
      themeMode: ThemeMode.system,

      // Define routes for navigation
      onGenerateRoute: (RouteSettings routeSettings) {
        return MaterialPageRoute<void>(
          settings: routeSettings,
          builder: (BuildContext context) {
            switch (routeSettings.name) {
              case SampleItemDetailsView.routeName:
                return const SampleItemDetailsView();
              case SampleItemListView.routeName:
              default:
                return const SampleItemListView();
            }
          },
        );
      },
    );
  }
}
