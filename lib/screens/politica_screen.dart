import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Equivalente a PoliticaActivity: exibe a política de privacidade a partir
/// de um HTML local, assim como o app original fazia com
/// file:///android_asset/politica_privacidade.html
class PoliticaScreen extends StatefulWidget {
  const PoliticaScreen({super.key});

  @override
  State<PoliticaScreen> createState() => _PoliticaScreenState();
}

class _PoliticaScreenState extends State<PoliticaScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.disabled)
      ..loadFlutterAsset('assets/html/politica_privacidade.html');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Política de Privacidade')),
      body: WebViewWidget(controller: _controller),
    );
  }
}
