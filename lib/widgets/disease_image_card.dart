import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:photo_view/photo_view.dart';
import '../data/content_data.dart';

/// Exibe uma foto clínica/tricoscópica com zoom (equivalente ao PhotoView do
/// app original) e a legenda com os achados daquela imagem.
///
/// IMPORTANTE: as fotos originais (arquivos em res/drawable) não foram
/// enviadas, apenas os nomes referenciados no XML. Adicione os arquivos em
/// assets/images/<nome>.jpg (ou .png) para que apareçam corretamente. Caso
/// a imagem não seja encontrada, um placeholder é exibido no lugar.
class DiseaseImageCard extends StatelessWidget {
  final DiseaseImage image;

  const DiseaseImageCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final assetPath = 'assets/images/${image.asset}.jpg';
    return Card(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: SizedBox(
              height: 280,
              width: double.infinity,
              child: _ZoomableImage(assetPath: assetPath, fallbackName: image.asset),
            ),
          ),
          const Divider(height: 1, color: Color(0xFFC4C4C4)),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                image.caption,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ZoomableImage extends StatelessWidget {
  final String assetPath;
  final String fallbackName;

  const _ZoomableImage({required this.assetPath, required this.fallbackName});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _assetExists(assetPath),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data == true) {
          return GestureDetector(
            onTap: () => _openFullscreen(context),
            child: PhotoView(
              imageProvider: AssetImage(assetPath),
              minScale: PhotoViewComputedScale.contained,
              maxScale: PhotoViewComputedScale.covered * 3,
              backgroundDecoration: const BoxDecoration(color: Colors.white),
            ),
          );
        }
        return Container(
          color: const Color(0xFFEDEEF0),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.image_not_supported_outlined, size: 40, color: Colors.grey),
                const SizedBox(height: 6),
                Text(
                  fallbackName,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openFullscreen(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(backgroundColor: Colors.black),
        body: PhotoView(imageProvider: AssetImage(assetPath)),
      ),
    ));
  }

  Future<bool> _assetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }
}
