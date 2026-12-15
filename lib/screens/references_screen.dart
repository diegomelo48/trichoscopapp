import 'package:flutter/material.dart';
import '../data/content_data.dart';
import '../data/references.dart';
import '../widgets/references_section.dart';

class ReferencesScreen extends StatelessWidget {
  const ReferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = <MapEntry<String, List<Reference>>>[
      if (generalReferences.isNotEmpty) MapEntry('Gerais', generalReferences),
      for (final d in diseases)
        if ((diseaseReferences[d.id] ?? const []).isNotEmpty)
          MapEntry(d.title, diseaseReferences[d.id]!),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Referências')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Fontes bibliográficas do conteúdo apresentado no aplicativo. '
            'Toque em uma referência com link para abrir a fonte.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 12),
          if (groups.isEmpty) const Text('Nenhuma referência cadastrada.'),
          for (final g in groups) ...[
            const SizedBox(height: 12),
            Text(g.key, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            for (final r in g.value) ReferenceTile(reference: r),
          ],
          const SizedBox(height: 16),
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
