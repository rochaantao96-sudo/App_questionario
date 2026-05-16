# Ciência que Brota do Ser-tão (Flutter + Firebase)

MVP funcional para coleta de dados em campo com questionários, mídia (foto/áudio), GPS, funcionamento offline e sincronização.

## MVP implementado
- Login por e-mail/senha (Firebase Auth).
- Perfis administrador e entrevistador (estrutura de rotas e regras).
- Cadastro inicial de entrevistadores (tela admin).
- Criação de questionário e perguntas (telas admin + Firestore).
- Entrevista com resposta textual, captura de foto, gravação de áudio e GPS.
- Status de sincronização (pendente/sincronizando/sincronizado).
- Exportação CSV local.
- Regras de segurança Firestore e Storage.

## Estrutura
- `lib/models`: modelos e enums.
- `lib/services`: auth, firebase, mídia, gps, sync e export.
- `lib/screens/admin`: telas administrativas.
- `lib/screens/interviewer`: fluxo do entrevistador.
- `lib/screens/common`: login e roteamento.
- `firestore.rules` e `storage.rules`: segurança.

## Configuração
1. Instale Flutter e Firebase CLI.
2. Rode `flutter pub get`.
3. Configure projeto Firebase e adicione `google-services.json` em `android/app/`.
4. Habilite Authentication (Email/Senha), Firestore e Storage no console Firebase.
5. Faça deploy das regras:
   - `firebase deploy --only firestore:rules`
   - `firebase deploy --only storage`

## Executar
```bash
flutter run
```

## Gerar APK Android
```bash
flutter pub get
flutter build apk --release
```
APK final em: `build/app/outputs/flutter-apk/app-release.apk`.

## Coleções Firestore previstas
- `users`
- `questionnaires`
- `questions`
- `interviews`
- `answers`

## Melhorias pós-MVP
- Persistência offline robusta de entrevistas/fotos/áudios com fila Hive.
- Upload automático por conectividade (background).
- Tela web admin em Firebase Hosting para gestão completa.
- Exportação Excel (.xlsx) além de CSV.
