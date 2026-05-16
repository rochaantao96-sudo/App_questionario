import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/auth_service.dart';

class InterviewerManagementScreen extends StatefulWidget {
  const InterviewerManagementScreen({super.key});
  @override
  State<InterviewerManagementScreen> createState() => _InterviewerManagementScreenState();
}

class _InterviewerManagementScreenState extends State<InterviewerManagementScreen> {
  final email = TextEditingController();
  final senha = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrevistadores')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: email, decoration: const InputDecoration(labelText: 'E-mail entrevistador')),
          TextField(controller: senha, decoration: const InputDecoration(labelText: 'Senha inicial')),
          ElevatedButton(onPressed: () => context.read<AuthService>().createInterviewer(email.text, senha.text), child: const Text('Cadastrar')),
          const Text('Ativar/Desativar: implementar via Firestore campo ativo.'),
        ]),
      ),
    );
  }
}
