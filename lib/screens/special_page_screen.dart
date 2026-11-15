import 'package:flutter/material.dart';
import '../data/content_data.dart';
import '../widgets/content_view.dart';

/// Equivalente a PadroesTricoscopicosActivity, ExameTricoscopiaActivity e
/// BiopsiaCouroCabeludoActivity: telas de conteúdo único, sem abas.
class SpecialPageScreen extends StatelessWidget {
  final SpecialPage page;

  const SpecialPageScreen({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(page.title)),
      body: SingleChildScrollView(
        child: ContentView(blocks: page.blocks),
      ),
    );
  }
}
