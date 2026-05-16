import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Painel Administrador')),
      body: ListView(children: [
        ListTile(title: const Text('Cadastro de entrevistadores'), onTap: () => context.go('/admin/interviewers')),
        ListTile(title: const Text('Criar questionário'), onTap: () => context.go('/admin/questionnaire')),
        ListTile(title: const Text('Criar perguntas'), onTap: () => context.go('/admin/questions')),
        ListTile(title: const Text('Exportação CSV'), onTap: () => context.go('/admin/export')),
      ]),
    );
  }
}
