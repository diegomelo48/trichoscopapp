import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/references.dart';
import '../theme/app_theme.dart';

Future<void> openReferenceUrl(BuildContext context, String url) async {
  final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Não foi possível abrir o link.')),
    );
  }
}

class ReferenceTile extends StatelessWidget {
  final Reference reference;
  const ReferenceTile({super.key, required this.reference});

  @override
  Widget build(BuildContext context) {
    final url = reference.url;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: url == null ? null : () => openReferenceUrl(context, url),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 2, right: 8),
              child: Icon(Icons.menu_book_outlined, size: 18, color: kBrandDark),
            ),
            Expanded(
              child: Text(
                reference.citation,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.35,
                  color: url == null ? Colors.black87 : const Color(0xFF0B57D0),
                  decoration: url == null ? null : TextDecoration.underline,
                ),
              ),
            ),
            if (url != null)
              const Padding(
                padding: EdgeInsets.only(left: 6, top: 2),
                child: Icon(Icons.open_in_new, size: 16, color: Color(0xFF0B57D0)),
              ),
          ],
        ),
      ),
    );
  }
}

/// Bloco "Referências" + aviso educacional, exibido no fim das telas de conteúdo.
class ReferencesSection extends StatelessWidget {
  final List<Reference> references;
  const ReferencesSection({super.key, required this.references});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Divider(),
          const SizedBox(height: 8),
          const Text(
            'Referências',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Color(0xFF2C3E50)),
          ),
          const SizedBox(height: 6),
          if (references.isEmpty)
            const Text('Nenhuma referência cadastrada.', style: TextStyle(color: Colors.black54))
          else
            for (final r in references) ReferenceTile(reference: r),
          const SizedBox(height: 12),
          const Text(
            'Conteúdo de caráter educacional. Não substitui a avaliação clínica '
            'nem o julgamento do médico.',
            style: TextStyle(fontSize: 12.5, fontStyle: FontStyle.italic, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
