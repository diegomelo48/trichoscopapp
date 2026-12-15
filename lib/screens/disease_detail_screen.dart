import 'package:flutter/material.dart';
import '../data/content_data.dart';
import '../data/references.dart';
import '../widgets/content_view.dart';
import '../widgets/references_section.dart';
import '../widgets/disease_image_card.dart';

/// Equivalente às Activities *Activity.java que usavam ViewPager + TabLayout
/// com as abas "Resumo" e "Imagens".
class DiseaseDetailScreen extends StatelessWidget {
  final Disease disease;

  const DiseaseDetailScreen({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(disease.title),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Resumo'),
              Tab(text: 'Imagens'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ContentView(blocks: disease.resumo),
                  ReferencesSection(
                    references: [
                      ...(diseaseReferences[disease.id] ?? const <Reference>[]),
                      ...generalReferences,
                    ],
                  ),
                ],
              ),
            ),
            ListView.builder(
              padding: const EdgeInsets.all(6),
              itemCount: disease.images.length,
              itemBuilder: (context, index) => DiseaseImageCard(image: disease.images[index]),
            ),
          ],
        ),
      ),
    );
  }
}
