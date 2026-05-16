import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../services/firebase_service.dart';

class QuestionEditorScreen extends StatefulWidget {
  const QuestionEditorScreen({super.key});
  @override
  State<QuestionEditorScreen> createState() => _QuestionEditorScreenState();
}

class _QuestionEditorScreenState extends State<QuestionEditorScreen> {
  final texto = TextEditingController();
  QuestionType tipo = QuestionType.shortText;
  final service = FirebaseService();
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Criar Perguntas')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            TextField(controller: texto, decoration: const InputDecoration(labelText: 'Texto da pergunta')),
            DropdownButton<QuestionType>(value: tipo, items: QuestionType.values.map((e) => DropdownMenuItem(value: e, child: Text(e.name))).toList(), onChanged: (v) => setState(() => tipo = v!)),
            ElevatedButton(
              onPressed: () => service.createQuestion(Question(id: DateTime.now().millisecondsSinceEpoch.toString(), questionnaireId: 'q1', texto: texto.text, tipo: tipo, obrigatoria: true, ordem: 1)),
              child: const Text('Salvar Pergunta'),
            )
          ]),
        ),
      );
}
