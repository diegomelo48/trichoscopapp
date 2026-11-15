import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import '../widgets/auth_widgets.dart';
import 'main_menu_screen.dart';

const List<String> _estados = [
  'UF', 'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'ES', 'GO', 'MA', 'MT',
  'MS', 'MG', 'PA', 'PB', 'PR', 'PE', 'PI', 'RJ', 'RN', 'RS', 'RO',
  'RR', 'SC', 'SP', 'SE', 'TO', 'DF',
];
const List<String> _sexos = ['Sexo', 'Masculino', 'Feminino'];

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _crm = TextEditingController();
  final _password = TextEditingController();
  String _estado = _estados.first;
  String _sexo = _sexos.first;
  bool _loading = false;

  @override
  void dispose() {
    _username.dispose();
    _email.dispose();
    _crm.dispose();
    _password.dispose();
    super.dispose();
  }

  void _msg(String t) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  Future<void> _register() async {
    if (_username.text.trim().isEmpty) return _msg('Nome de usuário está vazio!');
    if (_password.text.trim().isEmpty) return _msg('A senha está vazia!');
    if (_email.text.trim().isEmpty) return _msg('Email está vazio!');
    if (_crm.text.trim().isEmpty) return _msg('CRM obrigatório!');
    if (_estado == 'UF') return _msg('Estado obrigatório!');
    if (_sexo == 'Sexo') return _msg('Sexo obrigatório!');

    setState(() => _loading = true);
    UserCredential cred;
    try {
      cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _password.text.trim(),
      );
    } on FirebaseAuthException catch (_) {
      if (mounted) {
        _msg('E-mail já cadastrado! Faça login!');
        setState(() => _loading = false);
      }
      return;
    }

    // Equivalente a sendUserData(): grava o perfil em users/{uid}. A senha NÃO
    // é gravada no banco (já fica protegida no Firebase Auth).
    try {
      await UserService.save(
        cred.user!.uid,
        UserProfileData(
          username: _username.text.trim(),
          crm: _crm.text.trim(),
          estado: _estado,
          sexo: _sexo,
          email: _email.text.trim(),
        ),
      );
    } catch (_) {}

    if (!mounted) return;
    _msg('Registrado com sucesso! Bem vindo!');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainMenuScreen()),
      (r) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset('assets/images/logotipo.png', height: 90),
          const SizedBox(height: 8),
          const Text(
            'Cadastro',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, color: kBrandDark, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          AuthField(controller: _username, hint: 'Nome de usuário', icon: Icons.person_outline),
          const SizedBox(height: 12),
          AuthField(
            controller: _email,
            hint: 'E-mail',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AuthField(
                  controller: _crm,
                  hint: 'CRM',
                  icon: Icons.badge_outlined,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AuthDropdown(
                  value: _estado,
                  items: _estados,
                  onChanged: (v) => setState(() => _estado = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AuthDropdown(
            value: _sexo,
            items: _sexos,
            onChanged: (v) => setState(() => _sexo = v),
          ),
          const SizedBox(height: 12),
          AuthField(
            controller: _password,
            hint: 'Senha',
            icon: Icons.lock_outline,
            obscure: true,
          ),
          const SizedBox(height: 20),
          AuthButton(label: 'Cadastrar', loading: _loading, onPressed: _register),
          const SizedBox(height: 8),
          Center(
            child: AuthLink(
              text: 'Já tem uma conta? Entrar',
              onTap: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
