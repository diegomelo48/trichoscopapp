import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/menu_items.dart';
import '../data/content_data.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'disease_detail_screen.dart';
import 'special_page_screen.dart';
import 'sobre_screen.dart';
import 'politica_screen.dart';
import 'profile_screen.dart';
import 'references_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  void _onTapItem(BuildContext context, MenuItemData item) {
    switch (item.type) {
      case MenuTargetType.disease:
        final disease = diseases.firstWhere((d) => d.id == item.targetId);
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => DiseaseDetailScreen(disease: disease)),
        );
        break;
      case MenuTargetType.special:
        final page = specialPages.firstWhere((p) => p.id == item.targetId);
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => SpecialPageScreen(page: page)),
        );
        break;
      case MenuTargetType.sobre:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const SobreScreen()),
        );
        break;
      case MenuTargetType.politica:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const PoliticaScreen()),
        );
        break;
    }
  }

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Desconectado!')),
    );
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TrichoscopApp'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Meu perfil',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sair',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.95,
                ),
                itemCount: mainMenuItems.length,
                itemBuilder: (context, index) {
                  final item = mainMenuItems[index];
                  return _MenuCard(item: item, onTap: () => _onTapItem(context, item));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ReferencesScreen()),
                    ),
                    icon: const Icon(Icons.menu_book_outlined, size: 18, color: kBrandDark),
                    label: const Text('Referências', style: TextStyle(color: kBrandDark)),
                  ),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const PoliticaScreen()),
                    ),
                    icon: const Icon(Icons.privacy_tip_outlined, size: 18, color: kBrandDark),
                    label: const Text('Privacidade', style: TextStyle(color: kBrandDark)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final MenuItemData item;
  final VoidCallback onTap;

  const _MenuCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(item.asset, width: 56, height: 56),
              const SizedBox(height: 8),
              Flexible(
                child: Text(
                  item.title.replaceAll('\n', ' '),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
