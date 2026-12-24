/// Referências bibliográficas do conteúdo médico do app (guideline 1.4.1 da Apple).
class Reference {
  final String citation; // citação completa
  final String? url; // link para a fonte
  const Reference(this.citation, {this.url});
}

/// Referências gerais de tricoscopia (aparecem em todas as telas de conteúdo
/// e na tela "Referências").
const List<Reference> generalReferences = [
  Reference(
    'Rudnicka L, Olszewska M, Rakowska A, Slowinska M. Trichoscopy update 2011. '
    'J Dermatol Case Rep. 2011;5(4):82-88.',
    url: 'https://doi.org/10.3315/jdcr.2011.1083',
  ),
  Reference(
    'Miteva M, Tosti A. Hair and scalp dermatoscopy. J Am Acad Dermatol. '
    '2012;67(5):1040-1048.',
    url: 'https://doi.org/10.1016/j.jaad.2012.02.013',
  ),
  Reference(
    'Inui S. Trichoscopy for common hair loss diseases: algorithmic method for '
    'diagnosis. J Dermatol. 2011;38(1):71-75.',
    url: 'https://doi.org/10.1111/j.1346-8138.2010.01119.x',
  ),
  Reference(
    'Rudnicka L, Olszewska M, Rakowska A, Kowalska-Oledzka E, Slowinska M. '
    'Trichoscopy: a new method for diagnosing hair loss. J Drugs Dermatol. '
    '2008;7(7):651-654.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Trichoscopy+a+new+method+for+diagnosing+hair+loss',
  ),
];

/// Alopecias cicatriciais e foliculites com cicatriz.
const List<Reference> _cicatricial = [
  Reference(
    'Olsen EA, Bergfeld WF, Cotsarelis G, et al. Summary of North American Hair '
    'Research Society (NAHRS)-sponsored Workshop on Cicatricial Alopecia, Duke '
    'University Medical Center, February 10 and 11, 2001. J Am Acad Dermatol. '
    '2003;48(1):103-110.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Summary+of+North+American+Hair+Research+Society+sponsored+Workshop+on+Cicatricial+Alopecia',
  ),
  Reference(
    'Olsen E, Stenn K, Bergfeld W, et al. Update on cicatricial alopecia. '
    'J Investig Dermatol Symp Proc. 2003;8(1):18-19.',
    url: 'https://doi.org/10.1046/j.1523-1747.2003.12166.x',
  ),
  Reference(
    'Ross EK, Tan E, Shapiro J. Update on primary cicatricial alopecias. '
    'J Am Acad Dermatol. 2005;53(1):1-37.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Update+on+primary+cicatricial+alopecias+Ross+Tan+Shapiro',
  ),
  Reference(
    'Tan E, Martinka M, Ball N, Shapiro J. Primary cicatricial alopecias: '
    'clinicopathology of 112 cases. J Am Acad Dermatol. 2004;50(1):25-32.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Primary+cicatricial+alopecias+clinicopathology+of+112+cases',
  ),
  Reference(
    'Rakowska A, Slowinska M, Kowalska-Oledzka E, et al. Trichoscopy of '
    'cicatricial alopecia. J Drugs Dermatol. 2012;11(6):753-758.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Trichoscopy+of+cicatricial+alopecia+Rakowska',
  ),
];

const List<Reference> _ffa = [
  Reference(
    'Tosti A, Piraccini BM, Iorizzo M, Misciali C. Frontal fibrosing alopecia in '
    'postmenopausal women. J Am Acad Dermatol. 2005;52(1):55-60.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Frontal+fibrosing+alopecia+in+postmenopausal+women+Tosti',
  ),
  Reference(
    'Kossard S, Lee MS, Wilkinson B. Postmenopausal frontal fibrosing alopecia: '
    'a frontal variant of lichen planopilaris. J Am Acad Dermatol. '
    '1997;36(1):59-66.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Postmenopausal+frontal+fibrosing+alopecia+a+frontal+variant+of+lichen+planopilaris',
  ),
];

/// Referências específicas por doença (chave = id em content_data.dart).
/// Doenças sem entrada aqui exibem apenas as referências gerais.
const Map<String, List<Reference>> diseaseReferences = {
  'alopecia_areata': [
    Reference(
      'Pratt CH, King LE Jr, Messenger AG, Christiano AM, Sundberg JP. Alopecia '
      'areata. Nat Rev Dis Primers. 2017;3:17011.',
      url: 'https://doi.org/10.1038/nrdp.2017.11',
    ),
  ],
  'alopecia_fibrosante_frontal': [..._ffa, ..._cicatricial],
  'liquen_plano_pilar': _cicatricial,
  'alopecia_fibrosante_androgenetico': _cicatricial,
  'lupus_eritematoso_discoide': _cicatricial,
  'alopecia_cicatricial_central_centrifuga': _cicatricial,
  'foliculite_dissecante': _cicatricial,
  'foliculite_queloidiana_nuca': _cicatricial,
  'foliculite_decalvante': [
    Reference(
      'Vañó-Galván S, Molina-Ruiz AM, Fernández-Crehuet P, et al. Folliculitis '
      'decalvans: a multicentre review of 82 patients. J Eur Acad Dermatol '
      'Venereol. 2015;29(9):1750-1757.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/?term=Folliculitis+decalvans+a+multicentre+review+of+82+patients',
    ),
    ..._cicatricial,
  ],
};
