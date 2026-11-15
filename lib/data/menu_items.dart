enum MenuTargetType { disease, special, sobre, politica }

class MenuItemData {
  final String title;
  final String asset;
  final MenuTargetType type;
  final String? targetId; // disease id ou special page id

  const MenuItemData({
    required this.title,
    required this.asset,
    required this.type,
    this.targetId,
  });
}

// Ordem e ícones extraídos de activity_main.xml (card1..card19 + sobre)
const List<MenuItemData> mainMenuItems = [
  MenuItemData(
    title: 'Padrões\nTricoscópicos',
    asset: 'assets/images/prancheta.png',
    type: MenuTargetType.special,
    targetId: 'padroes_tricoscopicos',
  ),
  MenuItemData(
    title: 'Alopecia Androgenética\nFeminina',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_androgenetica_feminina',
  ),
  MenuItemData(
    title: 'Alopecia Androgenética\nMasculina',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_androgenetica_masculina',
  ),
  MenuItemData(
    title: 'Eflúvio\nTelógeno',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'efluvio_telogeno',
  ),
  MenuItemData(
    title: 'Alopecia Areata',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_areata',
  ),
  MenuItemData(
    title: 'Tricotilomania',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'tricotilomania',
  ),
  MenuItemData(
    title: 'Tricoteiromania',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'tricoteiromania',
  ),
  MenuItemData(
    title: 'Tinea Capitis',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'tinea_capitis',
  ),
  MenuItemData(
    title: 'Alopecia\npor Tração',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_tracao',
  ),
  MenuItemData(
    title: 'Alopecia Frontal\nFibrosante',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_fibrosante_frontal',
  ),
  MenuItemData(
    title: 'Líquen Plano\nPilar',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'liquen_plano_pilar',
  ),
  MenuItemData(
    title: 'Alopecia Fibrosante\nPadrão Androgenético\nFAPD',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_fibrosante_androgenetico',
  ),
  MenuItemData(
    title: 'Lúpus Eritematoso\nDiscoide',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'lupus_eritematoso_discoide',
  ),
  MenuItemData(
    title: 'Alopecia Cicatricial\nCentral Centrífuga',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'alopecia_cicatricial_central_centrifuga',
  ),
  MenuItemData(
    title: 'Foliculite\nDecalvante',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'foliculite_decalvante',
  ),
  MenuItemData(
    title: 'Foliculite\nAbscedante/Dissecante',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'foliculite_dissecante',
  ),
  MenuItemData(
    title: 'Foliculite\nQueloidiana',
    asset: 'assets/images/lupa.png',
    type: MenuTargetType.disease,
    targetId: 'foliculite_queloidiana_nuca',
  ),
  MenuItemData(
    title: 'Tricoscopia:\nPasso-a-Passo',
    asset: 'assets/images/prancheta.png',
    type: MenuTargetType.special,
    targetId: 'exame_tricoscopia',
  ),
  MenuItemData(
    title: 'Biópsia de Couro\nCabeludo: Passo-a-Passo',
    asset: 'assets/images/prancheta.png',
    type: MenuTargetType.special,
    targetId: 'biopsia_couro_cabeludo',
  ),
  MenuItemData(
    title: 'Sobre',
    asset: 'assets/images/sobre.png',
    type: MenuTargetType.sobre,
  ),
];
