# Arquitetura proposta (MVP evolutivo)

## Stack
- Kotlin + Jetpack Compose
- Room (offline-first)
- WorkManager (sincronização em background)
- Firebase Auth + Firestore + Storage (nuvem central)
- Exportação CSV/Excel via geração de arquivo local e upload

## Camadas
1. **ui/**: telas, navegação e estados.
2. **domain/**: casos de uso (login, iniciar coleta, salvar resposta, sincronizar).
3. **data/**:
   - `local/`: Room e cache offline.
   - `repository/`: regra offline-first.
   - `remote/`: Firebase/Google APIs.
4. **sync/**: workers para retry automático quando internet voltar.

## Fluxo de navegação
1. Login.
2. Se admin: Painel > Gerenciar entrevistadores > Gerenciar questionários > Exportar.
3. Se entrevistador: Lista de questionários liberados > Responder pergunta por pergunta > Confirmar envio.

## Modelo de dados (resumo)
- `users`: login/senha/hash/perfil.
- `questionnaires`: formulários.
- `questions`: perguntas e tipo (texto curto, longo, múltipla escolha, checkbox, número, data, localização, foto, áudio).
- `responses`: metadados da resposta (entrevistador, data/hora, gps, sync).
- (próximos passos) `answer_items`, `question_options`, `media_links`, `assignments`.

## Sincronização offline
- Toda resposta salva localmente imediatamente.
- Worker periódico envia pendentes quando rede disponível.
- Conflito resolvido por `updatedAt` mais recente e `responseId` imutável.

## Segurança
- Senha com hash forte (Argon2/BCrypt no backend).
- Regras do Firebase por papel (admin/interviewer).
- Dados sensíveis criptografados em trânsito e com backups.

## Exportação
- Geração CSV com colunas: entrevistador, data/hora, questionário, pergunta, resposta, lat/lon/precisão, link foto, link áudio.
- Arquivo pode ser aberto no Excel.
