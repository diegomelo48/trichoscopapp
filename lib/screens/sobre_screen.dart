import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Substitua por Image.asset('assets/images/logotipo.png') quando
            // o arquivo de logo original for adicionado.
            Image.asset('assets/images/logotipo.png', width: 180, height: 180),
            const SizedBox(height: 16),
            const Text(
              '©Copyright - 2021',
              style: TextStyle(color: kBrandDark, fontStyle: FontStyle.italic, fontSize: 16),
            ),
            const SizedBox(height: 6),
            const Text(
              'Dra. Caren dos Santos Lima',
              style: TextStyle(color: kBrandDark, fontStyle: FontStyle.italic, fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Mestranda do PPG-CIPE – Programa de Pós-graduação Mestrado '
              'Profissional em Cirurgia e Pesquisa Experimental – UEPA',
              textAlign: TextAlign.center,
              style: TextStyle(color: kBrandDark, fontStyle: FontStyle.italic, fontSize: 16),
            ),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: Color(0xFFC4C4C4), width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Objetivos do Aplicativo',
                      style: TextStyle(fontWeight: FontWeight.bold, color: kBrandDark, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    _objective(
                      Icons.looks_one,
                      'Validar o aplicativo TrichoscopApp como ferramenta de ensino de '
                      'tricoscopia e interpretação de achados tricoscópicos.',
                    ),
                    _objective(
                      Icons.looks_two,
                      'Favorecer o ensino e aprendizagem da tricoscopia nos serviços de '
                      'Residência Médica em Dermatologia.',
                    ),
                    _objective(
                      Icons.looks_3,
                      'Contribuir para o desenvolvimento das habilidades e competências '
                      'relacionadas ao ensino e aprendizagem em Tricoscopia.',
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Público-alvo',
                      style: TextStyle(fontWeight: FontWeight.bold, color: kBrandDark, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'O aplicativo é destinado a médicos residentes de Dermatologia em '
                      'formação, bem como a dermatologistas já atuantes, que desejem '
                      'aprimorar seus conhecimentos em Tricoscopia.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: kBrandDark, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _objective(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: kBrandDark, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(color: kBrandDark, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
