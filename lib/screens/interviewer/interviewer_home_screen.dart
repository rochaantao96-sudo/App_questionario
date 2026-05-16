import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InterviewerHomeScreen extends StatelessWidget {
  const InterviewerHomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Início Entrevistador')),
        body: ListView(children: [
          ListTile(title: const Text('Questionários disponíveis'), onTap: () => context.go('/interviewer/questionnaires')),
          ListTile(title: const Text('Sincronização'), onTap: () => context.go('/interviewer/sync')),
        ]),
      );
}
