/// Referências bibliográficas do conteúdo médico do app (exigência da
/// Apple, guideline 1.4.1). PREENCHA com as fontes reais usadas no conteúdo.
class Reference {
  final String citation; // citação completa (ABNT/Vancouver)
  final String? url; // link (DOI, PubMed, site da revista...) - opcional
  const Reference(this.citation, {this.url});
}

/// Referências gerais do aplicativo (aparecem na tela "Referências" e nas
/// páginas de Padrões Tricoscópicos, Tricoscopia e Biópsia).
const List<Reference> generalReferences = [
  // Exemplo (apague e coloque as suas):
  // Reference('Sobrenome A, Sobrenome B. Título do artigo. Revista. 2020;10(2):100-110.',
  //     url: 'https://doi.org/10.xxxx/xxxxx'),
];

/// Referências específicas por doença. A chave é o `id` usado em
/// content_data.dart: alopecia_androgenetica_feminina,
/// alopecia_androgenetica_masculina, efluvio_telogeno, alopecia_areata,
/// tricotilomania, tricoteiromania, tinea_capitis, alopecia_tracao,
/// alopecia_fibrosante_frontal, liquen_plano_pilar,
/// alopecia_fibrosante_androgenetico, lupus_eritematoso_discoide,
/// alopecia_cicatricial_central_centrifuga, foliculite_decalvante,
/// foliculite_dissecante, foliculite_queloidiana_nuca.
const Map<String, List<Reference>> diseaseReferences = {
  // 'alopecia_areata': [
  //   Reference('Citação completa...', url: 'https://...'),
  // ],
};
