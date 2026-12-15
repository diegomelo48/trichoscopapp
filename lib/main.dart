import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } else {
    // No Android o google-services.json já inicializa o Firebase nativamente.
    await Firebase.initializeApp();
  }
  runApp(const TrichoscopApp());
}

class TrichoscopApp extends StatelessWidget {
  const TrichoscopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrichoscopApp',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const SplashScreen(),
    );
  }
}
