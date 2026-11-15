import 'package:flutter/material.dart';
import '../data/content_data.dart';

/// Renderiza uma lista de [ContentBlock] preservando negrito/quebras de linha,
/// da mesma forma como os TextViews originais do Android eram exibidos.
class ContentView extends StatelessWidget {
  final List<ContentBlock> blocks;
  final EdgeInsetsGeometry padding;

  const ContentView({
    super.key,
    required this.blocks,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final block in blocks) ...[
            if (block.bold)
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 6),
                child: Text(
                  block.text.trim(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Color(0xFF2C3E50),
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  block.text,
                  style: const TextStyle(fontSize: 15.5, height: 1.4),
                ),
              ),
            if (block.bold)
              const Divider(height: 1, thickness: 1, color: Color(0xFFDDDDDD)),
          ],
        ],
      ),
    );
  }
}
