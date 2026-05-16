import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'screens/common/app_router.dart';
import 'services/auth_service.dart';
import 'services/sync_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Hive.initFlutter();
  await Hive.openBox('offline_queue');

  runApp(const AppRoot());
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        Provider(create: (_) => SyncService()),
      ],
      child: Consumer<AuthService>(
        builder: (_, auth, __) => MaterialApp.router(
          title: 'Ciência que Brota do Ser-tão',
          theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
          routerConfig: buildRouter(auth),
        ),
      ),
    );
  }
}
