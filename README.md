# TrichoscopApp — versão Flutter

Migração do app Android nativo (Java) **TrichoscopApp** (pacote
`dev.diego.app.caren`) para Flutter. O app é uma referência de tricoscopia
para dermatologistas e médicos residentes, com telas de login/cadastro
(Firebase Auth) e 19 seções de conteúdo (padrões tricoscópicos, tipos de
alopecia, foliculites, exames, biópsia etc).

## Como rodar

```bash
flutter pub get
flutter run
```

Pré-requisitos: Flutter 3.x instalado, e um emulador/dispositivo Android
conectado (o projeto iOS não foi configurado — veja "Limitações" abaixo).

## O que foi migrado

| Original (Android/Java) | Flutter |
|---|---|
| `SplashScrActivity` | `lib/screens/splash_screen.dart` |
| `LoginActivity` | `lib/screens/login_screen.dart` |
| `RegistrationActivity` + `UserProfile` | `lib/screens/registration_screen.dart` |
| `PWresetActivity` | `lib/screens/pwreset_screen.dart` |
| `MainActivity` (grid de 19 cards) | `lib/screens/main_menu_screen.dart` + `lib/data/menu_items.dart` |
| `*Activity` com `ViewPager`+`TabLayout` (Resumo/Imagens) das 16 doenças | `lib/screens/disease_detail_screen.dart` (data-driven via `lib/data/content_data.dart`) |
| `PadroesTricoscopicosActivity`, `ExameTricoscopiaActivity`, `BiopsiaCouroCabeludoActivity` | `lib/screens/special_page_screen.dart` |
| `SobreActivity` | `lib/screens/sobre_screen.dart` |
| `PoliticaActivity` (WebView + HTML de assets) | `lib/screens/politica_screen.dart` (usa `webview_flutter`) |
| Firebase Auth / Realtime Database | `firebase_auth` / `firebase_database` |
| `google-services.json` | `android/app/google-services.json` (copiado do original) |

Todo o **conteúdo textual** dos 16 tipos de alopecia/foliculite e das 3
páginas de procedimento foi extraído programaticamente dos arquivos XML
originais (`fragment_resumo_*.xml`, `fragment_imagens_*.xml`,
`activity_padroes_tricoscopicos.xml`, `activity_exame_tricoscopia.xml`,
`activity_biopsia_couro_cabeludo.xml`) e está em
`lib/data/content_data.dart`. Isso preserva negrito/estrutura de cada bloco
de texto (achados tricoscópicos, "onde biopsiar", etc).

## Limitações conhecidas / pendências

1. **Fotos clínicas/tricoscópicas**: os arquivos de imagem originais (pasta
   `res/drawable`) não foram enviados durante a migração — apenas os nomes
   referenciados nos XMLs. Veja `assets/images/README.md` para a lista
   completa dos 78 arquivos esperados (formato `<nome>.jpg`). Sem esses
   arquivos, o app mostra um placeholder no lugar de cada foto — nada
   quebra, apenas fica sem a imagem até você adicioná-la.

2. **Política de Privacidade**: o HTML original
   (`assets/politica_privacidade.html` do projeto Android) também não foi
   enviado. Criei um placeholder em `assets/html/politica_privacidade.html`
   — substitua pelo conteúdo real.

3. **Logo/ícone do app** (`@drawable/logotipo`, ícones dos objetivos na tela
   Sobre): não enviados. Usei ícones do Material Design como substitutos
   temporários (`Icons.search`, etc). Troque por `Image.asset(...)` quando
   tiver os arquivos originais.

4. **iOS**: não configurado (não havia `GoogleService-Info.plist` no
   material enviado, apenas o `google-services.json` do Android). Para
   suportar iOS/Web, rode:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   Isso regenera `lib/firebase_options.dart` com todas as plataformas.

5. **Realtime Database URL**: assumi a URL padrão
   `https://trichoscopapp-default-rtdb.firebaseio.com` em
   `lib/firebase_options.dart`. Confirme a URL real no Console do Firebase
   do projeto `trichoscopapp` e ajuste se necessário.

6. **Ícones de mipmap/launcher**: gerei ícones placeholder simples (círculo
   azul). Substitua os PNGs em `android/app/src/main/res/mipmap-*` pelo
   ícone real do app quando disponível.

## Estrutura do projeto

```
lib/
  main.dart
  firebase_options.dart
  data/
    content_data.dart      # conteúdo de todas as doenças (gerado dos XMLs)
    menu_items.dart         # itens do menu principal (ordem/ícones)
  theme/
    app_theme.dart
  widgets/
    content_view.dart       # renderiza blocos de texto (negrito/normal)
    disease_image_card.dart # card de imagem com zoom (photo_view) + legenda
  screens/
    splash_screen.dart
    login_screen.dart
    registration_screen.dart
    pwreset_screen.dart
    main_menu_screen.dart
    disease_detail_screen.dart
    special_page_screen.dart
    sobre_screen.dart
    politica_screen.dart
assets/
  html/politica_privacidade.html
  images/README.md          # lista dos 78 arquivos de imagem esperados
android/                     # projeto Android nativo (mesmo applicationId)
```
