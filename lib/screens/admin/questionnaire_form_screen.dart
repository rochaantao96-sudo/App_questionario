import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../services/firebase_service.dart';

class QuestionnaireFormScreen extends StatefulWidget {
  const QuestionnaireFormScreen({super.key});
  @override
  State<QuestionnaireFormScreen> createState() => _QuestionnaireFormScreenState();
}

class _QuestionnaireFormScreenState extends State<QuestionnaireFormScreen> {
  final titulo = TextEditingController();
  final descricao = TextEditingController();
  final service = FirebaseService();
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Criar/Editar Questionário')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            TextField(controller: titulo, decoration: const InputDecoration(labelText: 'Título')),
            TextField(controller: descricao, decoration: const InputDecoration(labelText: 'Descrição')),
            ElevatedButton(
              onPressed: () => service.createQuestionnaire(
                Questionnaire(id: DateTime.now().millisecondsSinceEpoch.toString(), titulo: titulo.text, descricao: descricao.text),
                'adminUid',
              ),
              child: const Text('Salvar'),
            )
          ]),
        ),
      );
}
