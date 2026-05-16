import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/sync_service.dart';

class SyncStatusScreen extends StatefulWidget {
  const SyncStatusScreen({super.key});
  @override
  State<SyncStatusScreen> createState() => _SyncStatusScreenState();
}

class _SyncStatusScreenState extends State<SyncStatusScreen> {
  String status = 'pendente';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Sincronização')),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('Status atual: $status'),
            ElevatedButton(
              onPressed: () async {
                setState(() => status = 'sincronizando');
                final result = await context.read<SyncService>().syncAllPending();
                setState(() => status = result);
              },
              child: const Text('Sincronizar agora'),
            )
          ]),
        ),
      );
}
