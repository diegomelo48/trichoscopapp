// GENERATED FILE - conteúdo extraído do app Android original (TrichoscopApp)
// Não editar manualmente as listas de conteúdo; ajuste build_dataset.py + gen_dart.py se precisar regenerar.

class ContentBlock {
  final String text;
  final bool bold;
  const ContentBlock(this.text, {this.bold = false});
}

class DiseaseImage {
  final String asset;
  final String caption;
  const DiseaseImage(this.asset, this.caption);
}

class Disease {
  final String id;
  final String title;
  final List<ContentBlock> resumo;
  final List<DiseaseImage> images;
  const Disease({required this.id, required this.title, required this.resumo, required this.images});
}

class SpecialPage {
  final String id;
  final String title;
  final List<ContentBlock> blocks;
  const SpecialPage({required this.id, required this.title, required this.blocks});
}

const List<Disease> diseases = [
  Disease(
    id: 'alopecia_androgenetica_feminina',
    title: 'Alopecia Androgenética Feminina',
    resumo: [
      ContentBlock('Alopecia Androgenética Feminina ou Alopecia de Padrão Feminino de distribuição', bold: true),
      ContentBlock('É um tipo de alopecia não cicatricial difusa, que acomete principalmente as regiões fronto-parietais e vértice do couro cabeludo, levando ao afinamento e miniaturização dos fios.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A tricoscopia dessas pacientes deve ser feita sempre de forma comparativa entre as regiões fronto-parietal, vértice e occipital.', bold: false),
      ContentBlock('Achados tricoscópicos (regiões fronto-parietal e vértice):', bold: true),
      ContentBlock('\n* Variabilidade no diâmetro das hastes (>20%) – anisotriquia / “miniaturização folicular”\n\n* Pontos amarelos\n\n* Pelos velos\n\n* Pelos curtos e finos\n\n* Unidades foliculares com hastes únicas\n\n* Halo marrom perifolicular (“Sinal peripilar”)\n\n* Rede em favo de mel (nos casos mais avançados e de longa duração devido à fotoexposição)', bold: false),
      ContentBlock('Critérios Diagnósticos Tricoscópicos (Rakowska et al, 2009)', bold: true),
      ContentBlock('\n1)	Critérios Maiores\n\n• 4 ou mais pontos amarelos em quatro campos tricoscópicos sob aumento de 70X na região frontal\n\n• Redução na espessura média das hastes capilares na região frontal quando comparada à occipital (inversão do padrão fronto-occipital)\n\n• Mais de 10% de fios finos (<0,03mm de espessura) na região frontal', bold: false),
      ContentBlock('\n2)	Critérios Menores\n\n• Proporção de unidades foliculares com hastes únicas na região frontal comparada a occipital > 2:1\n\n• Proporção do número de pelos velos na região frontal comparada a occipital > 1,5:1\n\n• Proporção de folículos pilosos com halo marrom peripilar na região frontal comparada a occipital > 3:1.\n\n\n\nA presença de 2 critérios maiores ou 1 maior e 2 menores confirma o diagnóstico.', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Região fronto-parietal:\n\n- áreas de maior variação no diâmetro das hastes\n\n- áreas com hastes únicas por unidade folicular', bold: false),
    ],
    images: [
      DiseaseImage('aagf_foto1', '•	Pontos amarelos\n\n•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Halo marrom perifolicular (“Sinal peripilar”)'),
      DiseaseImage('aagf_foto2', '•	Pontos amarelos\n\n•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Pelos velos'),
      DiseaseImage('aagf_foto3', '•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Halo marrom perifolicular (“Sinal peripilar”)\n\n•	Pelos velos'),
      DiseaseImage('aagf_foto4', '•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Pontos amarelos\n\n•	Pelos velus'),
    ],
  ),
  Disease(
    id: 'alopecia_androgenetica_masculina',
    title: 'Alopecia Androgenética Masculina',
    resumo: [
      ContentBlock('Alopecia Androgenética Masculina', bold: true),
      ContentBlock('É um tipo de alopecia não cicatricial difusa, que se inicia nos recessos fronto-temporais e progride até o vértice do couro cabeludo, levando ao afinamento e miniaturização dos fios.', bold: false),
      ContentBlock('Importante!!', bold: true),
      ContentBlock('A tricoscopia desses pacientes deve ser feita de forma comparativa entre as regiões fronto-parietal, vértice e occipital.', bold: false),
      ContentBlock('Achados tricoscópicos (regiões fronto-parietal e vértice):', bold: true),
      ContentBlock('\n* Variabilidade no diâmetro das hastes (>20%) – anisotriquia / “Miniaturização folicular”\n\n* Pontos amarelos\n\n* Pelos velos\n\n* Pelos curtos e finos\n\n* Unidades foliculares com hastes únicas\n\n* Halo marrom perifolicular (“Sinal peripilar”)\n\n* Rede em favo de mel (nos casos mais avançados e de longa duração devido à fotoexposição)', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Região fronto-parietal:\n\n- áreas de maior variação no diâmetro das hastes\n\n- áreas com hastes únicas por unidade folicular', bold: false),
    ],
    images: [
      DiseaseImage('aagm_foto1', '•	Pontos amarelos\n\n•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Pelos velos'),
      DiseaseImage('aagm_foto2', '•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Pelos velos\n\n•	Rede pigmentar em favo de mel'),
      DiseaseImage('aagm_foto3', '•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Halo marrom perifolicular (“Sinal peripilar”)\n\n•	Pontos amarelos'),
      DiseaseImage('aagm_foto4', '•	Pontos amarelos\n\n•	Hastes finas e curtas (miniaturizadas)\n\n•	Unidades foliculares com hastes únicas\n\n•	Pelos velos'),
    ],
  ),
  Disease(
    id: 'efluvio_telogeno',
    title: 'Eflúvio Telógeno',
    resumo: [
      ContentBlock('Eflúvio Telógeno', bold: true),
      ContentBlock('Alopecia não cicatricial difusa, que se inicia geralmente 3 meses após um evento desencadeante e na maioria das vezes é auto-limitada.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock(' A tricoscopia desses pacientes é inespecífica, porém sua realização é útil para exclusão de outras possíveis causas de perda capilar. O diagnóstico do eflúvio telógeno é clínico, baseado principalmente na anamnese do paciente.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Pelos curtos de repilação\n\n* Unidades foliculares com hastes únicas em todas as regiões do couro cabeludo (nos casos mais avançados)', bold: false),
    ],
    images: [
      DiseaseImage('efluvio_telogeno_foto1', '• Pelos curtos de repilação\n\n• Ausência de variação na espessura das hastes'),
      DiseaseImage('efluvio_telogeno_foto2', '• Pelos curtos de repilação\n\n• Variação no diâmetro dos fios <20%'),
      DiseaseImage('efluvio_telogeno_foto3', '• Pelos curtos de repilação\n\n• Variação no diâmetro dos fios <20%'),
    ],
  ),
  Disease(
    id: 'alopecia_areata',
    title: 'Alopecia Areata',
    resumo: [
      ContentBlock('Alopecia Areata', bold: true),
      ContentBlock('Alopecia não cicatricial imunomediada, que pode se manifestar como placas (únicas ou múltiplas bem delimitadas), perda isolada de todos os fios do couro cabeludo (alopecia areata total) ou associada a perda dos pelos corporais (alopecia areata universal).', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A tricoscopia é uma ferramenta importante para avaliar a atividade de doença e a eficácia do tratamento. Buscar os sinais de atividade principalmente na periferia das lesões.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n• Sinais de atividade', bold: true),
      ContentBlock('\n* Pelos peládicos (“pelos em ponto de exclamação”)\n\n* Coudability hairs (pelos peládicos alongados)\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Pseudomoniletrix e constrições de Pohl-Pinkus\n\n* Pelos em cotovelo', bold: false),
      ContentBlock('\n• Sinais de cronicidade', bold: true),
      ContentBlock('\n* Pontos amarelos\n\n* Pelos velos\n', bold: false),
      ContentBlock('\n• Sinais de repilação', bold: true),
      ContentBlock('\n* Pelos circulares (“pelos em rabo de porco”)\n\n* Pelos curtos de repilação', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Periferia da placa:\n\n- pelos peládicos\n\n- pontos pretos\n\n- pelos quebrados', bold: false),
    ],
    images: [
      DiseaseImage('alopecia_areata_foto1', '• Pelos peládicos\n\n• Pontos amarelos\n\n• Pelos quebrados\n\n• Pelos velos\n\n• Pelos finos e curtos de repilação'),
      DiseaseImage('alopecia_areata_foto2', '• Pelos peládicos\n\n• Pelos em cotovelo\n\n• Pontos pretos\n\n• Pelos quebrados\n\n• Pontos amarelos\n\n• Pelos curtos de repilação'),
      DiseaseImage('alopecia_areata_foto3', '• Pontos pretos\n\n• Pontos amarelos\n\n• Pelos curtos de repilação\n\n• Pelos circulares'),
      DiseaseImage('alopecia_areata_foto4', '• Pontos pretos\n\n• Pelos quebrados\n\n• Pelos peládicos\n\n• Coudability hair\n\n• Pelos velos'),
      DiseaseImage('alopecia_areata_foto5', '• Pontos pretos\n\n• Pelos quebrados\n\n• Pelos peládicos\n\n• Pelos em cotovelo\n\n• Constrição de Pohl-Pinkus'),
      DiseaseImage('alopecia_areata_foto6', '• Pontos pretos\n\n• Pelos quebrados\n\n• Pelos peládicos\n\n• Coudability hair\n\n• Pelos velos'),
    ],
  ),
  Disease(
    id: 'tricotilomania',
    title: 'Tricotilomania',
    resumo: [
      ContentBlock('Tricotilomania', bold: true),
      ContentBlock('Alopecia auto-induzida decorrente do hábito do paciente de arrancar os próprios cabelos de forma compulsiva. As lesões se manifestam como placas de alopecia de formato irregular e podem afetar qualquer área do corpo, sendo mais comuns no couro cabeludo, cílios e supercílios.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A tricoscopia apresenta um padrão caótico e seus achados traduzem os danos decorrentes do estiramento e fratura das hastes durante o arrancamento.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Pelos quebrados de comprimentos diversos\n\n* Pontos pretos.\n\n* Pelos curtos com tricoptilose\n\n* Pelos em chama\n\n* Pelos encurvados/enrolados\n\n* Pelo em tulipa\n\n* Pelo em gancho\n\n* Sinal em V\n\n* Pó capilar\n\n* Pseudopeládico', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Periferia ou centro da placa:\n\n- pelos quebrados\n\n- pontos pretos\n\n- pelos distróficos', bold: false),
    ],
    images: [
      DiseaseImage('tricotilomania_foto1', '• Pelos quebrados de comprimentos diversos\n\n• Pontos pretos\n\n• Pelos curtos com tricoptilose\n\n• Pseudopeládicos'),
      DiseaseImage('tricotilomania_foto2', '• Pelo em chama de vela\n\n• Pelos quebrados de comprimentos diversos\n\n• Pontos pretos\n\n• Pelos curtos com tricoptilose\n\n• Pó capilar'),
      DiseaseImage('tricotilomania_foto3', '• Pelos quebrados de comprimentos diversos\n\n• Pontos pretos\n\n• Pelos em chama de vela\n\n• Pó capilar'),
      DiseaseImage('tricotilomania_foto4', '• Pelos em tulipa\n\n• Pelos quebrados de comprimentos diversos'),
      DiseaseImage('tricotilomania_foto5', '• Pelos em chama de vela\n\n• Pelos em ganchos\n\n• Pelos quebrados de comprimentos diversos\n\n• Pontos pretos\n\n• Crostas hemáticas'),
      DiseaseImage('tricotilomania_foto6', '• Pelos em chama de vela\n\n• Pelos em tulipa\n\n• Pelos curtos com tricoptilose\n\n• Pelos quebrados de comprimentos diversos\n\n• Pontos pretos'),
    ],
  ),
  Disease(
    id: 'tricoteiromania',
    title: 'Tricoteiromania',
    resumo: [
      ContentBlock('Tricoteiromania', bold: true),
      ContentBlock('Rarefação capilar auto-induzida decorrente do hábito repetitivo de coçar e/ou esfregar o couro cabeludo, resultando na fratura longitudinal dos pelos. É comum a associação desses quadros com outras dermatoses como o líquen simples crônico do couro cabeludo.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Pelos em vassoura (fratura longitudinal da haste em 2 ou + partes) – mais característico\n\n* Eritema\n\n* Descamação inter e perifolicular\n\n* Pelos quebrados em diversas alturas.', bold: false),
    ],
    images: [
      DiseaseImage('tricoteiromania_foto1', '• Pelos em vassoura\n\n• Pelos quebrados\n\n• Pontos pretos\n\n• Descamação interfolicular'),
      DiseaseImage('tricoteiromania_foto2', '• Pelos em vassoura\n\n• Pelos quebrados\n\n• Descamação interfolicular\n\n• Eritema interfolicular'),
      DiseaseImage('tricoteiromania_foto3', '• Pelos em vassoura\n\n• Pelos quebrados\n\n• Pontos pretos\n\n• Descamação interfolicular\n\n• Eritema interfolicular'),
    ],
  ),
  Disease(
    id: 'tinea_capitis',
    title: 'Tinea Capitis',
    resumo: [
      ContentBlock('Tinea Capitis', bold: true),
      ContentBlock('Alopecia em placas, geralmente com descamação associada, decorrente da infecção do couro cabeludo por fungos dermatófitos que afeta principalmente crianças. ', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A tricoscopia pode revelar achados específicos que permitem o diagnóstico confirmatório, bem como inferir o tipo de parasitismo do fungo, além de auxiliar no seguimento terapêutico e no controle de cura da doença.', bold: false),
      ContentBlock('\n* Pelos em código de barras / código Morse\n\n* Pelos em zig-zag / cotovelo', bold: false),
      ContentBlock('Fungos ectothrix (Microsporum sp)', bold: false),
      ContentBlock('* Pelos em saca-rolha', bold: false),
      ContentBlock('Fungos endothrix\n(Trichophyton sp.)', bold: false),
      ContentBlock('\n* Pelos em vírgula\n\n* Pelos quebrados\n\n* Pontos pretos\n\n* Descamação interfolicular', bold: false),
      ContentBlock('Comuns em ambas as formas de parasitismo', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Idealmente fazer exame micológico direto dos pelos afetados.\n\n* Caso haja necessidade de biópsia, escolher:\n\n- pelos em código de barra\n\n- pelos em saca-rolha\n\n- pelos em vírgula', bold: false),
    ],
    images: [
      DiseaseImage('tinea_capitis_foto1', '• Pelos em saca-rolhas\n\n• Pelos em vírgulas\n\n• Pelos quebrados\n\n• Pontos pretos'),
      DiseaseImage('tinea_capitis_foto2', '• Pelos em vírgula\n\n• Pelos em saca-rolha\n\n• Descamação inter e perifolicular\n\n• Eritema interfolicular'),
      DiseaseImage('tinea_capitis_foto3', '• Pelos em vírgula\n\n• Pelos em saca-rolha\n\n• Pontos pretos\n\n• Pelos quebrados\n\n• Descamação inter e perifolicular\n\n• Eritema interfolicular'),
      DiseaseImage('tinea_capitis_foto4', '• Pelos em código de barra\n\n• Pelos quebrados\n\n• Pelos em cotovelo'),
      DiseaseImage('tinea_capitis_foto5', '• Pelos em saca-rolhas\n\n• Pelos em vírgula\n\n• Pelos quebrados\n\n• Descamação interfolicular'),
    ],
  ),
  Disease(
    id: 'alopecia_tracao',
    title: 'Alopecia por Tração',
    resumo: [
      ContentBlock('Alopecia por tração', bold: true),
      ContentBlock('Resulta da tensão repetitiva e excessiva sobre a haste capilar, geralmente associada a penteados como “rabo-de-cavalo apertado”, coques, “dread-locks”, tranças, extensões capilares etc. Em suas fases iniciais, as lesões são reversíveis, porém, diante da persistência do fator desencadeante, as áreas de alopecia podem se tornar permanentes.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('\n1)	Quando as áreas frontais e temporais são afetadas, pode haver preservação de fios velos e finos na linha de implantação, caracterizando o “sinal da franja”.\n\n2)	A presença de cilindros nas hastes denota tração ativa.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n• Fase inicial (não cicatricial)', bold: true),
      ContentBlock('\n* Cilindros capilares (“casts”)\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Eritema e descamação perifoliculares\n\n* Pelos velos\n\n* Redução do número de hastes terminais', bold: false),
      ContentBlock('\n• Fase tardia (cicatricial)', bold: true),
      ContentBlock('\n* Perda das aberturas foliculares\n\n* Áreas brancas cicatriciais\n\n* Eventuais pontos pretos, pelos quebrados e cilindros capilares – caso a causa da tração persista\n\n* Pelos terminais mais finos', bold: false),
    ],
    images: [
      DiseaseImage('alopeciatracao1', '• Cilindros capilares (“casts”)\n\n• Descamação perifolicular\n\n• Redução do número de hastes terminais\n\n• Pelos curtos e velos preservados'),
      DiseaseImage('alopeciatracao2', '• Cilindros capilares (“casts”)\n\n• Descamação perifolicular\n\n• Eritema perifolicular\n\n• Redução do número de hastes terminais\n\n• Perda de aberturas foliculares'),
    ],
  ),
  Disease(
    id: 'alopecia_fibrosante_frontal',
    title: 'Alopecia Frontal Fibrosante',
    resumo: [
      ContentBlock('Alopecia Frontal Fibrosante', bold: true),
      ContentBlock('Alopecia cicatricial linfocítica crônica em faixa que acomete a linha de implantação do couro cabeludo. É mais frequente em mulheres pós-menopausa e geralmente se associa a perda dos pelos do supercílios, pápulas faciais, atrofia cutânea, pontos vermelhos glabelares, hipopgimentação vitiligo-símile ou liquen plano pigmentoso.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('\n1)	A perda dos supercílios é uma das primeiras manifestações da doença. A dermatoscopia dessa região apresenta achados sugestivos, e quando realizada precocemente permite o diagnóstico e tratamento adequados e a consequente reversão da alopecia local.\n\n2)	Alguns pacientes podem apresentar uma faixa de fios terminais preservados na linha de implantação, caracterizando o “Pseudo-sinal da franja”, o qual geralmente está associado a um melhor prognóstico.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('•	Couro cabeludo', bold: true),
      ContentBlock('\n* Ausência de pelos velos na\nlinha de implantação', bold: false),
      ContentBlock('mais\ncaracterístico', bold: false),
      ContentBlock('\n* Descamação perifolicular (tubular/ cilíndrica)\n\n* Eritema perifolicular\n\n* Pontos pretos (poucos)', bold: false),
      ContentBlock('Atividade\nde doença', bold: false),
      ContentBlock('\n* Pelos terminais solitários (“lonely hair”)\n\n* Pili torti\n\n* Pelos quebrados\n\n* Pigmentação azul-acinzentada perifolicular (padrão em alvo) – fototipo alto\n\n* Perda das aberturas foliculares', bold: false),
      ContentBlock('•	Supercílios:', bold: true),
      ContentBlock('\n* Pelos implantados em diferentes direções\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Áreas de atriquia', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Linha de implantação:\n\n- escamas perifoliculares\n\n- eritema perifolicular\n\n- pontos pretos ', bold: false),
    ],
    images: [
      DiseaseImage('aff1', '- LINHA DE IMPLANTAÇÃO\n\n• Ausência de pelos velos\n\n• Descamação perifolicular\n\n• Eritema perifolicular\n\n• Áreas brancas cicatriciais\n\n• Perda das aberturas foliculares'),
      DiseaseImage('aff2', '- LINHA DE IMPLANTAÇÃO\n\n• Ausência de pelos velos\n\n• Descamação perifolicular\n\n• Eritema perifolicular\n\n• Pelos terminais solitários (sinal do “lonely hair”)\n\n• Pontos pretos\n\n• Pelos quebrados\n\n• Pontos brancos\n\n• Perda das aberturas foliculares'),
      DiseaseImage('aff3', '- LINHA DE IMPLANTAÇÃO\n\n• Ausência de pelos velos\n\n• Pili torti\n\n• Pelos terminais solitários (sinal do “lonely hair”)\n\n• Pontos pretos\n\n• Pelos quebrados\n\n• Descamação perifolicular\n\n• Cilindros capilares\n\n• Eritema interfolicular e perifolicular\n\n• Áreas brancas cicatriciais\n\n• Perda das aberturas foliculares'),
      DiseaseImage('aff4', '- LINHA DE IMPLANTAÇÃO\n\n• Ausência de pelos velos\n\n• Pili torti\n\n• Eritema interfolicular e perifolicular\n\n• Áreas brancas cicatriciais\n\n• Perda das aberturas foliculares'),
      DiseaseImage('aff5', '- LINHA DE IMPLANTAÇÃO\n\n• Ausência de pelos velos\n\n• Pelos terminais solitários (sinal do “lonely hair”)\n\n• Descamação perifolicular\n\n• Cilindros capilares\n\n• Eritema perifolicular\n\n• Áreas brancas cicatriciais\n\n• Rede pigmentar irregular\n\n• Perda das aberturas foliculares'),
      DiseaseImage('aff6', '- SUPERCÍLIOS\n\n• Pelos implantados em diferentes direções\n\n• Pelos quebrados\n\n• Áreas de atriquia\n\n• Perda de aberturas foliculares'),
      DiseaseImage('aff7', '- SUPERCÍLIOS\n\n• Pelos implantados em diferentes direções\n\n• Pelos quebrados\n\n• Ponto preto\n\n• Áreas de atriquia\n\n• Perda de aberturas foliculares'),
    ],
  ),
  Disease(
    id: 'liquen_plano_pilar',
    title: 'Líquen Plano Pilar',
    resumo: [
      ContentBlock('Líquen Plano Pilar', bold: true),
      ContentBlock('Alopecia cicatricial linfocítica crônica que geralmente se manifesta como placas de alopecia no couro cabeludo associadas a eritema, prurido, queimação e dor.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A tricoscopia deve ser realizada em todo couro cabeludo, pois mesmo áreas clinicamente normais podem apresentar achados tricoscópicos leves, que podem evoluir para alopecia cicatricial futuramente.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Escamas perifoliculares (“tubular/ cilíndrica”) --> atividade de doença\n\n* Politriquia em pequenos tufos (4-5 hastes por unidade folicular) – estágios iniciais\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Pilli torti\n\n* Eritema perifolicular e/ou difuso\n\n* Pigmentação azul-acinzentada perifolicular (padrão em alvo) – fototipo alto\n\n* Perda das aberturas foliculares\n\n* Áreas vermelho-leitosas sem estruturas', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Periferia da placa:\n\n- escamas perifoliculares\n\n- eritema perifolicular\n\n- pequenos tufos\n\n- Pigmentação azul-acinzentada perifolicular\n\n\n\nObs: Evitar as áreas vermelho-leitosas e brancas sem estruturas.', bold: false),
    ],
    images: [
      DiseaseImage('lpp1', '• Descamação perifolicular\n\n• Cilindros capilares\n\n• Politriquia em pequenos tufos\n\n• Eritema perifolicular\n\n• Perda de aberturas foliculares\n\n• Áreas brancas sem estruturas'),
      DiseaseImage('lpp2', '• Pelos quebrados\n\n• Pili torti\n\n• Descamação peri e interfolicular\n\n• Eritema interfolicular difuso\n\n• Perda de aberturas foliculares\n\n• Áreas cicatriciais sem estruturas'),
      DiseaseImage('lpp3', '• Pelos quebrados\n\n• Pili torti\n\n• Ponto preto\n\n• Pigmentação azul-acinzentada perifolicular\n\n• Perda de aberturas foliculares'),
      DiseaseImage('lpp4', '• Politriquia em pequenos tufos\n\n• Escamas perifoliculares\n\n• Pili torti\n\n• Perda de aberturas foliculares\n\n• Eritema difuso'),
      DiseaseImage('lpp5', '• Politriquia em pequenos tufos\n\n• Escamas perifoliculares\n\n• Cilindros capilares\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('lpp6', '• Pili torti\n\n• Escamas perifoliculares\n\n• Cilindros capilares\n\n• Eritema difuso\n\n• Perda de aberturas foliculares'),
    ],
  ),
  Disease(
    id: 'alopecia_fibrosante_androgenetico',
    title: 'Alopecia Fibrosante em Padrão Androgenético (FAPD)',
    resumo: [
      ContentBlock('Alopecia Fibrosante em Padrão Androgenético ', bold: true),
      ContentBlock('Alopecia cicatricial linfocítica cuja inflamação e fibrose ocorrem em áreas andrógeno-dependentes. Geralmente, apresentam quadro de rarefação capilar na região central do couro cabeludo acompanhada de inflamação mais leve e menos sintomática que no líquen plano pilar.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A dermatoscopia mescla achados de alopecia androgenética com achados de líquen plano pilar.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Escamas perifoliculares (“tubular/ cilíndrica”)\n\n* Politriquia em pequenos tufos (4-5 hastes por unidade folicular)\n\n* Eritema perifolicular\n\n* Perda das aberturas foliculares (focal)\n\n* Aumento da variabilidade do diâmetro das hastes (>20%) – “Miniaturização folicular”\n\n* Pelos velos esparsos\n\n\n\nObs: Pontos amarelos geralmente estão ausentes', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Região fronto-parietal:\n\n- escamas perifoliculares\n\n- eritema perifolicular\n\n- pequenos tufos\n\n- áreas de maior variação no diâmetro das hastes\n\n- áreas de perda de abertura folicular', bold: false),
    ],
    images: [
      DiseaseImage('fapd1', '• Hastes finas (miniaturizadas)\n\n• Escamas perifoliculares\n\n• Eritema interfolicular\n\n• Politriquia em pequenos tufos\n\n• Perdas de aberturas foliculares'),
      DiseaseImage('fapd2', '• Hastes finas (miniaturizadas)\n\n• Unidades foliculares com hastes únicas\n\n• Escamas perifoliculares cilíndricas\n\n• Eritema interfolicular e perifolicular\n\n• Politriquia em pequenos tufos\n\n• Perdas de aberturas foliculares\n\n• Pontos brancos'),
      DiseaseImage('fapd3', '• Hastes finas (miniaturizadas)\n\n• Unidades foliculares com hastes únicas\n\n• Escamas perifoliculares cilíndricas\n\n• Eritema perifolicular\n\n• Perdas de aberturas foliculares\n\n• Pontos brancos e áreas brancas cicatriciais'),
      DiseaseImage('fapd4', '• Hastes finas (miniaturizadas)\n\n• Unidades foliculares com hastes únicas\n\n• Escamas perifoliculares cilíndricas\n\n• Politriquia em pequenos tufos\n\n• Perdas de aberturas foliculares'),
      DiseaseImage('fapd5', '• Hastes finas (miniaturizadas)\n\n• Unidades foliculares com hastes únicas\n\n• Escamas perifoliculares cilíndricas\n\n• Politriquia em pequenos tufos\n\n• Perdas de aberturas foliculares\n\n• Rede pigmentada em favo de mel'),
    ],
  ),
  Disease(
    id: 'lupus_eritematoso_discoide',
    title: 'Lúpus Eritematoso Discoide',
    resumo: [
      ContentBlock('Lúpus Eritematoso Discoide', bold: true),
      ContentBlock('Alopecia cicatricial linfocítica crônica secundária ao dano folicular decorrente do processo inflamatório auto-imune que afeta a epiderme interfolicular, que cursa com placas de alopecia eritemato-atróficas, irregulares com áreas de discromia na periferia da lesão.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('Os achados tricoscópicos que demonstram atividade de doença são vistos mais frequentemente na periferia das lesões.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Escamas inter e/ou perifoliculares\n\n* Eritema inter e/ou perifoliculares\n\n* Rolhas córneas\n\n* Pontos pretos\n\n* Pili torti\n\n* Discromia (descoloração/borrões acastanhados)\n\n* Pontos vermelhos\n\n* Pontos amarelos grandes circundados por telangiectasias\n\n* Telangiectasias arboriformes espessas\n\n* Pontos  cinza-azulados salpicados (“peppering”) –  fototipo alto\n\n* Perda de aberturas foliculares\n\n* Áreas vermelho-leitosas sem estruturas', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Periferia da placa:\n\n- rolhas córneas\n\n- eritema peripilar\n\n- descamação peripilar\n\n- discromia (descoloração acastanhada)\n\n- pontos cinza-azulados salpicados\n\n\n\nObs: Evitar as áreas vermelho-leitosas e brancas sem estruturas.', bold: false),
    ],
    images: [
      DiseaseImage('led1', '• Telangiectasias arboriformes espessas\n\n• Pili torti\n\n• Borrões acastanhados (discromia)\n\n• Escamas interfoliculares\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas'),
      DiseaseImage('led2', '• Descamação interfolicular e perifolicular\n\n• Eritema interfolicular\n\n• Rolhas córneas\n\n• Pelos quebrados\n\n• Pili torti\n\n• Borrões acastanhados (discromia)\n\n• Áreas vermelho-leitosas'),
      DiseaseImage('led3', '• Pontos vermelhos\n\n• Áreas vermelho-leitosas\n\n• Perda de aberturas foliculares'),
      DiseaseImage('led4', '• Pontos  cinza-azulados salpicados\n\n• Borrões acastanhados (discromia)\n\n• Eritema interfolicular\n\n• Perda de aberturas foliculares\n\n• Pili torti\n\n• Telangiectasias arboriformes espessas'),
      DiseaseImage('led5', '• Pontos amarelos circundados por telangiectasias\n\n• Pili torti\n\n• Descamação interfolicular\n\n• Perda de aberturas foliculares\n\n• Pelos quebrados\n\n• Pontos pretos'),
      DiseaseImage('led6', '• Telangiectasias arboriformes espessas\n\n• Rolhas córneas\n\n• Borrões acastanhados (discromia)\n\n• Perdas das aberturas foliculares'),
      DiseaseImage('led7', '• Telangiectasias arboriformes espessas\n\n• Rolhas córneas\n\n• Pelos quebrados\n\n• Pili torti\n\n• Borrões acastanhados (discromia)\n\n• Áreas vermelho leitosas\n\n• Perda das aberturas foliculares'),
    ],
  ),
  Disease(
    id: 'alopecia_cicatricial_central_centrifuga',
    title: 'Alopecia Cicatricial Central Centrífuga',
    resumo: [
      ContentBlock('Alopecia Cicatricial Central Centrífuga', bold: true),
      ContentBlock('Alopecia cicatricial linfocítica primária que se inicia no vértice do couro cabeludo e progride em direção às regiões laterais, afetando principalmente mulheres afrodescendentes.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('A dermatoscopia da alopecia cicatricial central centrífuga é uma ferramenta útil no seu diagnóstico uma vez que pode apresentar achados característicos dessa doença, como a presença de halo branco-acinzentado perifolicular.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Halo branco-acinzentado perifolicular – mais característico.\n\n* Descoloração azul-acinzentada\n\n* Pili torti\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Descamação perifolicular\n\n* Eritema perifolicular\n\n* Perda de aberturas foliculares\n\n* Áreas brancas cicatriciais irregulares', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Periferia da placa:\n\n- Halo branco-acinzentado perifolicular\n\n- pelos quebrados\n\n- pontos pretos\n\n\n\nObs: Evitar as áreas brancas sem estruturas', bold: false),
    ],
    images: [
      DiseaseImage('accc_foto1', '• Halo branco-acinzentado perifolicular\n\n• Descamação perifolicular\n\n• Eritema perifolicular\n\n• Áreas brancas cicatriciais irregulares\n\n• Perda das aberturas foliculares'),
      DiseaseImage('accc_foto2', '• Halo branco-acinzentado perifolicular\n\n• Descoloração azul-acinzentada perifolicular\n\n• Descamação perifolicular\n\n• Pili torti\n\n• Ponto preto\n\n• Áreas brancas cicatriciais irregulares\n\n• Perda das aberturas foliculares'),
      DiseaseImage('accc_foto3', '• Halo branco-acinzentado perifolicular\n\n• Descamação perifolicular\n\n• Eritema perifolicular\n\n• Pili torti\n\n• Pontos pretos\n\n• Pelos quebrados\n\n• Áreas brancas cicatriciais'),
    ],
  ),
  Disease(
    id: 'foliculite_decalvante',
    title: 'Foliculite Decalvante',
    resumo: [
      ContentBlock('Foliculite Decalvante', bold: true),
      ContentBlock('Alopecia cicatricial primária neutrofílica que acomete principalmente a área do vértice de pacientes do sexo masculino, cursando com formação de politriquia e pústulas foliculares.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('\n1)	A dermatoscopia deve ser realizada primeiramente a seco para avaliar o padrão da descamação e em seguida, sob imersão para examinar o padrão vascular.\n\n2)	O quadro clínico deve ser diferenciado de líquen plano infectado, no qual também pode ocorrer politriquia, porém geralmente com menor quantidade de hastes por unidade folicular (< 6 hastes por unidade folicular).', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Politriquia em grandes tufos (> 6 hastes por unidade folicular)\n\n* Pústulas perifoliculares\n\n* Descamação perifolicular espessa – pode formar cilindros capilares\n\n* Hiperplasia perifolicular em “padrão de explosão estrelar”\n\n* Crostas hemático-melicéricas perifoliculares\n\n* Vasos capilares em alças alongadas (concêntricos ao redor dos folículos)\n\n* Borrões azulados\n\n* Áreas vermelho-leitosas sem estruturas\n\n* Perdas das aberturas foliculares', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n* Periferia da placa:\n\n- Politriquia\n\n- Escamas perifoliculares\n\n- Hiperplasia perifolicular\n\n\n\nObs: Evitar as áreas vermelho-leitosas sem estruturas', bold: false),
    ],
    images: [
      DiseaseImage('decalvante1', '• Politriquia em grandes tufos\n\n• Pústulas perifoliculares\n\n• Descamação interfolicular espessa\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('decalvante2', '• Politriquia em grandes tufos\n\n• Pústulas perifoliculares\n\n• Pili torti\n\n• Escamas perifoliculares espessas\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('decalvante3', '• Politriquia em grandes tufos\n\n• Escamas perifoliculares espessas\n\n• Vasos capilares em alças alongadas (concêntricos ao redor dos folículos)\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('decalvante4', '• Politriquia em grandes tufos\n\n• Escamas perifoliculares espessas\n\n• Hiperplasia perifolicular em “padrão de explosão estrelar”\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('decalvante5', '• Politriquia em grandes tufos\n\n• Escamas perifoliculares espessas\n\n• Vasos capilares em alças alongadas\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('decalvante6', '• Politriquia em grandes tufos\n\n• Escamas perifoliculares espessas\n\n• Borrões azulados\n\n• Pili torti\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
      DiseaseImage('decalvante7', '• Politriquia em grandes tufos\n\n• Pústulas perifoliculares\n\n• Escamas perifoliculares espessas\n\n• Crostas hemáticas e melicéricas\n\n• Vasos capilares em alças alongadas (concêntricos ao redor dos folículos)\n\n• Perda de aberturas foliculares\n\n• Áreas vermelho-leitosas sem estruturas'),
    ],
  ),
  Disease(
    id: 'foliculite_dissecante',
    title: 'Foliculite Abscedante/Dissecante',
    resumo: [
      ContentBlock('Foliculite Dissecante / Celulite Abscedante', bold: true),
      ContentBlock('Alopecia cicatricial neutrofílica associada a alterações na queratinização do folículo piloso. É mais comum em indivíduos do sexo masculino, de fototipos altos e pode ocorrer em concomitância a outros distúrbios da queratinização como a acne conglobata, hidradenite supurativa e cisto pilonidal (“tétrade da oclusão folicular”).', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('Clinicamente, manifesta-se em duas fases: inicial e tardia. Lesões iniciais, apesar de serem potencialmente reversíveis, podem evoluir com intensa inflamação e formação de abscessos, culminando com a formação de placas de alopecia cicatricial, quando não tratadas adequadamente. A tricoscopia é fundamental nesses casos, pois possibilita o diagnóstico correto e início precoce do tratamento.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n• Fase inicial (não cicatricial)', bold: true),
      ContentBlock('\n* Pontos amarelos “3D” (“em bolha de sabão”) – mais específico\n\n* Pústulas foliculares grandes\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Pelos curtos e finos\n\n* Cabelos circulares\n\n* Eritema (em graus variados)\n\n* Áreas amarelas sem estruturas', bold: false),
      ContentBlock('\n• Fase tardia (cicatricial)', bold: true),
      ContentBlock('\n* Fendas epidérmicas\n\n* Tampões de queratina isolados (pontos marrons grandes) – macrocomedões\n\n* Áreas violáceas\n\n* Pili torti\n\n* Perda das aberturas foliculares\n\n* Áreas brancas ', bold: false),
      ContentBlock('Onde biopsiar?', bold: true),
      ContentBlock('\n- pontos pretos\n\n- pelos quebrados\n\n- pontos amarelos “3D”', bold: false),
    ],
    images: [
      DiseaseImage('dissecante1', '• Pontos amarelos 3D (em bolha de sabão)\n\n• Pontos marrons grandes – macromedões\n\n• Pontos pretos\n\n• Pili torti\n\n• Eritema difuso\n\n• Áreas amarelas sem estruturas\n\n• Pústulas\n\n• Crostas melicéricas\n\n• Áreas violáceas'),
      DiseaseImage('dissecante2', '• Pontos amarelos 3D (em bolha de sabão)\n\n• Pontos pretos\n\n• Ponto marrom grande – macrocomedão\n\n• Pelos quebrados\n\n• Pili torti\n\n• Eritema difuso\n\n• Áreas violáceas'),
      DiseaseImage('dissecante3', '• Fenda epidérmica\n\n• Áreas violáceas\n\n• Pili torti\n\n• Perda de aberturas foliculares\n\n• Pústula'),
      DiseaseImage('dissecante4', '• Pontos amarelos 3D (em bolha de sabão)\n\n• Pontos pretos\n\n• Crostas melicéricas\n\n• Pelos circulares\n\n• Pili torti\n\n• Áreas violáceas\n\n• Pontos marrons grandes – macromedões'),
      DiseaseImage('dissecante5', '• Pontos pretos\n\n• Pelos quebrados\n\n• Pontos amarelos 3D (em bolha de sabão)\n\n• Pontos marrons grandes (macrocomedões)\n\n• Eritema\n\n• Áreas violáceas\n\n• Perda de aberturas foliculares'),
      DiseaseImage('dissecante6', '• Pontos marrons grandes – macrocomedoes\n\n• Pontos amarelos 3D (em bolha de sabão)\n\n• Pontos pretos\n\n• Pelos quebrados\n\n• Eritema\n\n• Pústulas\n\n• Áreas amarelas sem estruturas\n\n• Áreas violáceas'),
    ],
  ),
  Disease(
    id: 'foliculite_queloidiana_nuca',
    title: 'Foliculite Queloidiana da Nuca',
    resumo: [
      ContentBlock('Foliculite Queloidiana da Nuca / Acne Queloidiana da Nuca', bold: true),
      ContentBlock('Doença inflamatória crônica que afeta quase que exclusivamente a região occipital, sendo mais frequente em homens jovens e afrodescendentes, cursando com pápulas queloidianas que coalescem formando placas associadas a alopecia cicatricial no local.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('\n1)	O quadro clínico pode ocorrer em associação com outras causas de alopecia cicatricial como a foliculite decalvante, por isso é importante realizar a dermatoscopia de todo o couro cabeludo.\n\n2)	O couro cabeludo “aparentemente normal” também pode exibir achados como descamação perifolicular, cilindros e pequenos tufos.', bold: false),
      ContentBlock('Achados tricoscópicos:', bold: true),
      ContentBlock('\n* Descamação perifolicular – pode ocorrer formação de cilindros\n\n* Politriquia em pequenos tufos (<6 hastes por unidade folicular)\n\n* Pelos encravados\n\n* Pontos pretos\n\n* Pelos quebrados\n\n* Pústulas\n\n* Eritema em graus variados\n\n* Crostas \n\n* Halo esbranquiçado e descoloração marrom perifolicular (fototipos altos)\n\n* Perda de aberturas foliculares', bold: false),
    ],
    images: [
      DiseaseImage('foliculite_queloidiana1', '• Politriquia em pequenos e grandes tufos\n\n• Descamação perifolicular\n\n• Perda das aberturas foliculares\n\n• Eritema\n\n• Vasos puntiformes\n\n• Pregas cutâneas'),
      DiseaseImage('foliculite_queloidiana2', '• Pelos quebrados\n\n• Descamação perifolicular\n\n• Cilindros capilares\n\n• Pelos encravados\n\n• Descoloração marrom perifolicular\n\n• Halo branco perifolicular\n\n• Pregas cutâneas\n\n• Perda de aberturas foliculares\n\n• Eritema'),
      DiseaseImage('foliculite_queloidiana3', '• Politriquia em pequenos e grandes tufos\n\n• Descamação perifolicular\n\n• Pelos encravados\n\n• Descoloração marrom perifolicular\n\n• Perda de aberturas foliculares'),
      DiseaseImage('foliculite_queloidiana4', '• Pelos quebrados\n\n• Pústulas\n\n• Escamas peri e interfoliculares\n\n• Descoloração marrom perifolicular\n\n• Perda de aberturas foliculares\n\n• Crosta hemática\n\n• Eritema'),
    ],
  ),
];

const List<SpecialPage> specialPages = [
  SpecialPage(
    id: 'padroes_tricoscopicos',
    title: 'Padrões Tricoscópicos',
    blocks: [
      ContentBlock('Padrões Tricoscópicos', bold: true),
      ContentBlock('A tricoscopia é um exame não-invasivo do couro cabeludo e das hastes capilares realizado com o auxílio de um dermatoscópio, o qual permite o diagnóstico e seguimento clínico de inúmeras causas de alopecia e dermatoses do couro cabeludo. Padrões avaliados:\n\n1. Padrões foliculares\n\n2. Padrões interfoliculares\n\n3. Hastes pilosas\n\n4. Vascular', bold: false),
      ContentBlock('Padrões foliculares:', bold: true),
      ContentBlock('\n1. Pontos amarelos: óstios foliculares preenchidos por sebo ou queratina, podendo ou\nnão conter resíduos de haste no interior.\n\n- Quando pequenos, regulares e homogeneamente distribuídos na lesão, sugerem\nalopecia areata. Enquanto que em pouca quantidade e de distribuição irregular, são\nmais característicos na alopecia androgenética.\n\n- Na foliculite abscedante, são maiores e apresentam um duplo contorno, sendo\nchamados de “pontos amarelos 3D”\n\n\n2. Pontos pretos: cabelos quebrados a nível da emergência do folículo na pele\n\n- São frequentes na alopecia areata, tinea capitis e tricotilomania\n\n- Nas alopecias cicatriciais em atividade, podem ser vistos em pouca quantidade e\ngeralmente isolados.\n\n\n3. Pontos brancos/ ausência de aberturas foliculares: óstio folicular substituído por\nfibrose\n\n\n4. Pontos brancos em cabeça de alfinete: são estruturas arredondadas pequenas e fisiológicas que correspondem aos óstios das glândulas sudoríparas écrinas.\n\n\n5. Pontos vermelhos: aberturas foliculares alargadas e circundadas por vasos\nsanguíneos.\n\n- São característicos do lúpus discoide, mas podem ser vistos na região glabelar de\npacientes com alopecia frontal fibrosante.\n\n\n6. Pontos cinza-azulados: indicam inflamação folicular e incontinência pigmentar,\nsendo mais evidentes em pacientes de fototipo alto.\n\n- Podem ocorrer em alvo ao redor do folículo ou salpicado ao longo da área afetada\n\n\n7. Tampões ceratóticos: estruturas amarelo-acastanhadas nos óstios que decorrem da\nhiperceratose do folículo.\n\n\n8. Halos cinza-esbranquiçados: correspondem a fibrose lamelar concêntrica perifolicular que ocorre na alopecia cicatricial central centrífuga\n\n\n9. Sinal peripilar: halo marrom ao redor dos folículos miniaturizados ou não.\n\n\n10. Escamas perifoliculares: decorrem da hiperceratose e indicam inflamação ativa.', bold: false),
      ContentBlock('Padrões interfoliculares:', bold: true),
      ContentBlock('\n1. Escamas interfoliculares: indicam atividade inflamatória.\n\n- Escamas espessas, oleosas e amareladas são comuns na dermatite seborreica, enquanto que secas e esbranquiçadas são frequentes na psoríase\n\n- podem ocorrer também no lúpus, tinea capitis, foliculite decalvante e líquen plano pilar\n\n\n2. Pigmentos\n\n- Favo de mel: corresponde ao depósito de melanina nas cristas epidérmicas, sendo\nfisiológico em fototipos altos e áreas fotoexpostas. Em alopecias cicatriciais,\napresenta aspecto irregular na área afetada.\n\n- Borrões acastanhados/ descoloração acastanhada: indica incontinência pigmentar,\nsendo característico do lúpus discoide.\n\n\n3. Áreas/manchas brancas e áreas vermelho-leitosas: são comuns nas alopecias\ncicatriciais e indicam fibrose intensa na derme.', bold: false),
      ContentBlock('Hastes pilosas', bold: true),
      ContentBlock('\n1. Diâmetro/ variabilidade: variação de diâmetro entre os fios >20% é indício de\nminiaturização\n\n\n2. Pelos curtos:\n\n- Velos: são hipopigmentados, finos (<0,03mm de espessura) e curtos (<2mm de\ncomprimento)\n\n- De repilação: são pigmentados, base larga e ponta fina (>0,03mm de espessura)\ncom 2mm ou mais de comprimento\n\n\n3. Pelos quebrados: se rompem em diferentes comprimentos a partir da emergência\ndo óstio folicular\n\n\n4. Pelos distróficos:\n\n- Pelos peládicos: se assemelham ao ponto de exclamação (base fina e extremidade\ndistal larga)\n\n- Pili torti: pelos retorcidos ao longo de seu próprio eixo\n\n- Pelos em tulipa\n\n- Pelos em chama\n\n- Pelos em gancho\n\n- Pelos em saca-rolha\n\n- Pelos em vírgula\n\n\n5. Tufos / politriquia: ≥4 hastes por unidade folicular\n\n- pequenos tufos: <6 fios\n\n- grandes tufos: >6 fios\n\n\n6. Cilindros capilares: concreções tubulares de queratina que circundam as hastes\ncapilares', bold: false),
      ContentBlock('Padrões vasculares:', bold: true),
      ContentBlock('\n1. Telangiectasias finas: são fisiológicas na região occipital e temporal\n\n2. Vasos lineares alargados: ocorrem em condições de atrofia do couro cabeludo,\ncomo lúpus, colagenoses e atrofia por corticoide.\n\n3. Rede vascular: muito frequente em pacientes com atrofia na pele do couro\ncabeludo.\n\n4. Vasos arboriformes espessos: tortuosos e calibrosos (mais espessos que a haste\ncapilar), semelhantes a raízes de plantas. Muito sugestivos de lúpus discoide.\n\n5. Vasos alongados em grampo de cabelo ao redor das hastes: típicos da foliculite\ndecalvante\n\n6. Vasos puntiformes: em forma de pequenos pontos. São comuns no couro cabeludo\nnormal, dermatite seborreica e eczemas\n\n7. Vasos glomerulares: semelhantes aos glomérulos renais. São característicos da\npsoríase, geralmente são vistos em aumentos maiores (40X)\n\n8. Vasos em vírgula: podem ocorrer na psoríase e na dermatite seborreica', bold: false),
    ],
  ),
  SpecialPage(
    id: 'exame_tricoscopia',
    title: 'Tricoscopia: Passo-a-Passo',
    blocks: [
      ContentBlock('Passo-a-passo para o exame tricoscópico', bold: true),
      ContentBlock('Materiais necessários:', bold: true),
      ContentBlock('\n- Dermatoscópio\n\n- Pente (idealmente com cabo separador de mechas)\n\n- Líquido de imersão (ex: álcool 70, soro fisiológico, gel de ultrassom, água termal)\n\n- Proteção plástica ou filme plástico', bold: false),
      ContentBlock('Como realizar a tricoscopia:', bold: true),
      ContentBlock('\n1. Higienizar as mãos, o dermatoscópio e o pente antes de iniciar o exame.\n\n2. Expor a área a ser examinada com o auxílio do pente (em caso de rarefações difusas, fazer também uma risca no centro do couro cabeludo, unindo desde a linha de implantação anterior até a linha de implantação posterior).\n\n3. Ligar o dermatoscópio e acionar a luz polarizada. Em caso de lesões infectadas, colocar a proteção plástica sobre a lente antes de iniciar o exame.\n\n4. Fazer primeiro a dermatoscopia com contato e sem líquido de imersão.\n\n5. Em seguida, fazer a dermatoscopia com líquido de imersão.\n\n6. Ao final do exame, higienizar os materiais utilizados com álcool 70.', bold: false),
      ContentBlock('Dicas importantes:', bold: true),
      ContentBlock('\n* Para examinar escamas, cabelos brancos, finos, claros e/ou velos, a tricoscopia a seco (sem líquido de imersão) é mais indicada.\n\n* Para avaliar padrões vasculares, pontos amarelos em pacientes de fototipo baixo prefira a tricoscopia com imersão.\n\n* Ao examinar vasos e áreas de eritema, não pressionar muito o couro cabeludo. Fazer a dermatoscopia sem contato ou com contato exercendo o mínimo de pressão no local. Utilizar veículos em gel para fazer imersão, ajuda a reduzir a pressão sobre a pele nesses casos.\n\n* Diante de alopecias difusas e/ou em padrão androgenético, examinar as regiões frontal, centro-parietais, vértice e occipital do couro cabeludo.\n\n* Nas alopecias em placas, examinar a periferia e o centro das lesões, bem como as áreas perilesionais.\n\n* Sempre realizar a dermatoscopia das raízes das hastes obtidas durante a realização do teste de tração, a fim de diferenciar fios anágenos de telógenos.\n\n* Examinar todo couro cabeludo, incluindo as “áreas aparentemente normais”, bem como outras áreas pilosas do corpo (supercílios, cílios, barba e pelos corporais), pois em algumas formas de alopecias essas áreas também podem ser afetadas.\n\n* Indagar os pacientes sobre o uso de tinturas, tonalizantes, gel, spray, xampus secos e produtos de camuflagem, pois esses produtos podem deixar resíduos no couro cabeludo que servem de fatores de confusão durante o exame.\n\n* Caso o paciente pinte os cabelos, orientar que ele o faça no mínimo 5 dias antes da consulta e que realize pelo menos 3 lavagens antes do dia do exame.', bold: false),
    ],
  ),
  SpecialPage(
    id: 'biopsia_couro_cabeludo',
    title: 'Biópsia de Couro Cabeludo: Passo-a-Passo',
    blocks: [
      ContentBlock('Passo-a-passo para a biópsia de couro cabeludo', bold: true),
      ContentBlock('Materiais necessários:', bold: true),
      ContentBlock('\n- Dermatoscópio\n\n- Caneta de marcação cirúrgica\n\n- Luva estéril\n\n- Solução antisséptica (clorexidine, povidine, etc)\n\n- Gazes estéreis\n\n- Solução anestésica com vasoconstrictor\n\n- Seringa de 3ml\n\n- Agulha 30G ½ ou 26G ½\n\n- Campo cirúrgico fenestrado\n\n- Punch 4mm\n\n- Pinça Adson sem dente\n\n- Tesoura íris reta\n\n- Porta-agulha Mayo-Hegar\n\n- Fio Nylon 3-0\n\n- Fita adesiva microporada\n\n- Frasco com formol', bold: false),
      ContentBlock('Como realizar a biópsia:', bold: true),
      ContentBlock('\n1. Examinar e escolher a(s) área(s) a ser(em) biopsiada(s) utilizando o dermatoscópio.\n\n2. Delimitar o local da biópsia utilizando a caneta marcadora. Se necessário, realizar tricotomia dos pelos na região demarcada e ao redor dela.\n\n3. Paramentar-se com capote e luvas estéreis.\n\n4. Realizar a antissepsia do local escolhido com a solução antisséptica escolhida.\n\n5. Infiltrar a solução anestésica escolhida no local da biópsia (1-3ml por área) e aguardar alguns minutos, a fim de garantir o efeito vasoconstrictor.\n\n6. Colocar o campo fenestrado para isolar a região.\n\n7. Introduzir o Punch 4mm a 90° com a pele e realizar movimentos rotacionais em sentido horário até que se alcance o subcutâneo.\n\n8. Retirar a peça com auxílio da pinça de Adson, tomando cuidado para não danificar ou esmagar o tecido, e seccionar com a tesoura a nível do tecido subcutâneo.\n\n9. Colocar a peça em um frasco com formol e encaminhar para exame histopatológico.\n\n10. Suturar o local da biópsia com fio Nylon 3-0 com “ponto simples” ou “ponto em X” (mais hemostático).\n\n11. Limpar o local com soro fisiológico e fazer o curativo com fita microporada.\n\n\nObs: Orientar o paciente a realizar limpezas diárias no local com soro fisiológico e retirar os pontos 7-10dias do procedimento.', bold: false),
      ContentBlock('IMPORTANTE!!', bold: true),
      ContentBlock('\n* Sempre que possível, utilizar a tricoscopia para guiar a escolha do local a ser biopsiado, a fim de garantir maior acurácia diagnóstica.\n\n* Idealmente, devem ser realizadas 2 biópsias, sendo uma destinada para cortes transversais (horizontais) e outra para cortes longitudinais (verticais). Recomenda-se que em pelo menos uma das amostras sejam feitos cortes transversais.\n\n* Cortes horizontais/transversais são os únicos que permitem realizar contagem de folículos, verificar miniaturização e/ou telogenização e avaliar achados de alopecias cicatriciais muito focais/iniciais.\n\n* Cortes verticais/longitudinais são mais úteis para avaliar o acometimento epidérmico e da interface dermo-epidérmica, porém não permitem uma análise completa de todas as unidades foliculares presentes na amostra.\n\n* Sempre indicar na solicitação do exame histopatológico o sexo do paciente, idade, fototipo, história clínica, apresentação clínica, local da biópsia, hipóteses diagnósticas e qual o tipo de corte a ser realizado (transversal ou longitudinal).', bold: false),
    ],
  ),
];