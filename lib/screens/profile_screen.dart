import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'politica_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final User? _user = FirebaseAuth.instance.currentUser;
  final _username = TextEditingController();
  final _crm = TextEditingController();
  String _estado = kEstados.first;
  String _sexo = kSexos.first;

  bool _loading = true;
  bool _editing = false;
  bool _busy = false;
  bool _hasProfile = false;
  String? _error;
  UserProfileData? _data;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _username.dispose();
    _crm.dispose();
    super.dispose();
  }

  void _msg(String t) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  void _apply(UserProfileData? d) {
    _data = d;
    _username.text = d?.username ?? '';
    _crm.text = d?.crm ?? '';
    _estado = kEstados.contains(d?.estado) ? d!.estado : kEstados.first;
    _sexo = kSexos.contains(d?.sexo) ? d!.sexo : kSexos.first;
  }

  Future<void> _load() async {
    if (_user == null) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final d = await UserService.load(_user.uid);
      _apply(d);
      _hasProfile = d != null;
      _editing = d == null; // sem dados salvos: já abre para preencher
    } catch (_) {
      _error = 'Não foi possível carregar seus dados. Verifique a conexão e '
          'se o Realtime Database está configurado.';
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    if (_username.text.trim().isEmpty) return _msg('Nome de usuário está vazio!');
    if (_crm.text.trim().isEmpty) return _msg('CRM obrigatório!');
    if (_estado == 'UF') return _msg('Estado obrigatório!');
    if (_sexo == 'Sexo') return _msg('Sexo obrigatório!');

    setState(() => _busy = true);
    try {
      final d = UserProfileData(
        username: _username.text.trim(),
        crm: _crm.text.trim(),
        estado: _estado,
        sexo: _sexo,
        email: _user?.email ?? '',
      );
      await UserService.save(_user!.uid, d);
      _apply(d);
      _hasProfile = true;
      if (!mounted) return;
      setState(() => _editing = false);
      _msg('Perfil atualizado!');
    } catch (_) {
      if (mounted) _msg('Não foi possível salvar. Tente novamente.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _cancelEdit() {
    _apply(_data);
    setState(() => _editing = false);
  }

  Future<void> _deleteAccount() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir conta'),
        content: const Text(
          'Esta ação é permanente. Sua conta e os dados do seu perfil '
          '(nome, CRM, estado, sexo e e-mail) serão apagados e não poderão '
          'ser recuperados.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    final password = await showDialog<String>(
      context: context,
      builder: (_) => const _PasswordDialog(),
    );
    if (password == null || password.isEmpty || !mounted) return;

    setState(() => _busy = true);
    try {
      final user = FirebaseAuth.instance.currentUser!;
      // Reautentica (exigência de segurança do Firebase para excluir conta).
      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(email: user.email!, password: password),
      );
      try {
        await UserService.delete(user.uid);
      } catch (_) {}
      await user.delete();
      if (!mounted) return;
      _msg('Conta excluída com sucesso.');
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (r) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      final wrong = e.code == 'wrong-password' || e.code == 'invalid-credential';
      _msg(wrong ? 'Senha incorreta.' : 'Não foi possível excluir a conta. Tente novamente.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  InputDecoration _dec(String label, IconData icon) => InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: kBrandDark),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
      );

  Widget _info(IconData icon, String label, String value) => ListTile(
        leading: Icon(icon, color: kBrandDark),
        title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        subtitle: Text(
          value.isEmpty ? '—' : value,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Perfil'),
        actions: [
          if (!_loading && _error == null && !_editing)
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Editar',
              onPressed: () => setState(() => _editing = true),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_error!, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        FilledButton(onPressed: _load, child: const Text('Tentar novamente')),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Center(
                      child: CircleAvatar(
                        radius: 44,
                        backgroundColor: kBrandYellow,
                        child: Icon(Icons.person, size: 50, color: kBrandDark),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: Text(
                        _user?.email ?? '',
                        style: const TextStyle(fontSize: 15, color: Colors.black54),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_editing) ...[
                      if (!_hasProfile)
                        const Padding(
                          padding: EdgeInsets.only(bottom: 12),
                          child: Text(
                            'Não encontramos dados de perfil para esta conta. '
                            'Preencha abaixo e salve.',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ),
                      TextField(controller: _username, decoration: _dec('Nome de usuário', Icons.person_outline)),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _crm,
                        keyboardType: TextInputType.number,
                        decoration: _dec('CRM', Icons.badge_outlined),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: _estado,
                        isExpanded: true,
                        decoration: _dec('Estado', Icons.map_outlined),
                        items: kEstados.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                        onChanged: (v) => setState(() => _estado = v!),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: _sexo,
                        isExpanded: true,
                        decoration: _dec('Sexo', Icons.wc),
                        items: kSexos.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                        onChanged: (v) => setState(() => _sexo = v!),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          if (_hasProfile) ...[
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _busy ? null : _cancelEdit,
                                child: const Text('Cancelar'),
                              ),
                            ),
                            const SizedBox(width: 12),
                          ],
                          Expanded(
                            child: FilledButton(
                              onPressed: _busy ? null : _save,
                              child: _busy
                                  ? const SizedBox(
                                      height: 18, width: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2))
                                  : const Text('Salvar'),
                            ),
                          ),
                        ],
                      ),
                    ] else
                      Card(
                        child: Column(
                          children: [
                            _info(Icons.person_outline, 'Nome de usuário', _data?.username ?? ''),
                            const Divider(height: 1),
                            _info(Icons.email_outlined, 'E-mail', _user?.email ?? ''),
                            const Divider(height: 1),
                            _info(Icons.badge_outlined, 'CRM', _data?.crm ?? ''),
                            const Divider(height: 1),
                            _info(Icons.map_outlined, 'Estado', _data?.estado ?? ''),
                            const Divider(height: 1),
                            _info(Icons.wc, 'Sexo', _data?.sexo ?? ''),
                          ],
                        ),
                      ),
                    const SizedBox(height: 24),
                    ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined, color: kBrandDark),
                      title: const Text('Política de Privacidade'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const PoliticaScreen()),
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _busy ? null : _deleteAccount,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Excluir conta'),
                    ),
                  ],
                ),
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog();

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Confirme sua senha'),
      content: TextField(
        controller: _controller,
        obscureText: true,
        autofocus: true,
        decoration: const InputDecoration(hintText: 'Senha'),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Confirmar'),
        ),
      ],
    );
  }
}
