import 'package:flutter/material.dart';
import '../../services/export_service.dart';

class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Exportação CSV')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => ExportService().exportCsv([
              ['questionário', 'entrevistador', 'entrevistado', 'comunidade', 'município', 'data', 'pergunta', 'resposta', 'latitude', 'longitude', 'links_fotos', 'links_audios']
            ]),
            child: const Text('Gerar CSV'),
          ),
        ),
      );
}
