import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../theme/app_theme.dart';
import '../widgets/auth_widgets.dart';

class PWResetScreen extends StatefulWidget {
  const PWResetScreen({super.key});

  @override
  State<PWResetScreen> createState() => _PWResetScreenState();
}

class _PWResetScreenState extends State<PWResetScreen> {
  final _email = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _msg(String t) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> _reset() async {
    final email = _email.text.trim();
    if (email.isEmpty) return _msg('Por favor, digite o Email');
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      _msg('Enviado com sucesso! Verifique sua caixa de Email!');
      Navigator.of(context).pop();
    } on FirebaseAuthException catch (_) {
      if (mounted) _msg('Endereço de email inválido ou não cadastrado!');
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
          Image.asset('assets/images/logotipo.png', height: 110),
          const SizedBox(height: 8),
          const Text(
            'Recuperação de Senha',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, color: kBrandDark, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Você receberá um e-mail com instruções sobre como redefinir a senha.',
            textAlign: TextAlign.center,
            style: TextStyle(color: kBrandDark, fontSize: 15),
          ),
          const SizedBox(height: 20),
          AuthField(
            controller: _email,
            hint: 'E-mail',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 20),
          AuthButton(label: 'Recuperar Senha', loading: _loading, onPressed: _reset),
          const SizedBox(height: 8),
          Center(
            child: AuthLink(
              text: 'Volte para fazer login',
              onTap: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
