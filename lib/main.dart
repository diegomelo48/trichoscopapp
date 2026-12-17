import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? initError;
  try {
    await _initFirebase();
  } catch (e) {
    initError = e.toString();
  }
  runApp(initError == null
      ? const TrichoscopApp()
      : _InitErrorApp(message: initError));
}

Future<void> _initFirebase() async {
  if (Firebase.apps.isNotEmpty) return;
  try {
    // Config nativa: google-services.json (Android) / GoogleService-Info.plist (iOS)
    await Firebase.initializeApp();
  } catch (_) {
    // Sem config nativa: usa o firebase_options.dart
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }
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

/// Mostra o erro na tela em vez de ficar branco, para facilitar o diagnóstico.
class _InitErrorApp extends StatelessWidget {
  final String message;
  const _InitErrorApp({required this.message});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Text('Erro ao iniciar o Firebase:\n\n$message'),
            ),
          ),
        ),
      ),
    );
  }
}
