import 'package:flutter/material.dart';
import '../../services/gps_service.dart';
import '../../services/media_service.dart';

class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key});
  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> {
  final resposta = TextEditingController();
  final media = MediaService();
  final gps = GpsService();
  String status = 'pendente';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Entrevista')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(children: [
            const TextField(decoration: InputDecoration(labelText: 'Nome do entrevistado')),
            const TextField(decoration: InputDecoration(labelText: 'Comunidade')),
            const TextField(decoration: InputDecoration(labelText: 'Município')),
            const TextField(decoration: InputDecoration(labelText: 'Observações')),
            const SizedBox(height: 16),
            TextField(controller: resposta, decoration: const InputDecoration(labelText: 'Resposta da pergunta')),
            ElevatedButton(onPressed: () async => media.startAudio('audio_${DateTime.now().millisecondsSinceEpoch}'), child: const Text('Gravar áudio')),
            ElevatedButton(onPressed: () => media.stopAudio(), child: const Text('Parar áudio')),
            ElevatedButton(onPressed: () => media.capturePhoto(), child: const Text('Tirar foto')),
            ElevatedButton(
              onPressed: () async {
                final p = await gps.capture();
                setState(() => status = 'GPS: ${p.latitude}, ${p.longitude}, ±${p.accuracy}m');
              },
              child: const Text('Capturar GPS'),
            ),
            ElevatedButton(onPressed: () => setState(() => status = 'pendente'), child: const Text('Salvar resposta')),
            ElevatedButton(onPressed: () => setState(() => status = 'sincronizado'), child: const Text('Finalizar entrevista')),
            Text('Status: $status'),
          ]),
        ),
      );
}
