import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../theme/app_theme.dart';
import '../widgets/auth_widgets.dart';
import 'registration_screen.dart';
import 'pwreset_screen.dart';
import 'main_menu_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    // Equivalente a: if (firebaseAuth.getCurrentUser() != null) -> MainActivity
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (FirebaseAuth.instance.currentUser != null && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainMenuScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _msg(String t) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> _signIn() async {
    final email = _email.text.trim();
    final pw = _password.text.trim();
    if (email.isEmpty) return _msg('O campo do email está vazio.');
    if (pw.isEmpty) return _msg('O campo do senha está vazio.');

    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: pw);
      if (!mounted) return;
      _msg('Login bem sucedido');
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainMenuScreen()),
      );
    } on FirebaseAuthException catch (_) {
      if (mounted) _msg('Email ou senha inválidos ou não cadastrados!');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset('assets/images/logo_uepa.png', height: 100),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: Image.asset('assets/images/log_mestrado.png', height: 100, fit: BoxFit.contain)),
              const SizedBox(width: 8),
              Expanded(child: Image.asset('assets/images/logo_capes.png', height: 100, fit: BoxFit.contain)),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'TrichoscopApp',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25, color: kBrandDark, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          AuthField(
            controller: _email,
            hint: 'E-mail',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          AuthField(
            controller: _password,
            hint: 'Senha',
            icon: Icons.lock_outline,
            obscure: true,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: AuthLink(
              text: 'Esqueceu sua senha?',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PWResetScreen()),
              ),
            ),
          ),
          AuthButton(label: 'Entrar', loading: _loading, onPressed: _signIn),
          const SizedBox(height: 8),
          Center(
            child: AuthLink(
              text: 'Não tem uma conta? Cadastre-se',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const RegistrationScreen()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
