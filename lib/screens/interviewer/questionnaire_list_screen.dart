import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QuestionnaireListScreen extends StatelessWidget {
  const QuestionnaireListScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Questionários Liberados')),
        body: ListView(
          children: [ListTile(title: const Text('Questionário Exemplo'), subtitle: const Text('Toque para iniciar'), onTap: () => context.go('/interviewer/interview'))],
        ),
      );
}
