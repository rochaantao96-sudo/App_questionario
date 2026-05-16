import 'package:connectivity_plus/connectivity_plus.dart';

class SyncService {
  Stream<List<ConnectivityResult>> get connectivity => Connectivity().onConnectivityChanged;

  Future<String> syncAllPending() async {
    // TODO: enviar pendências de respostas/fotos/áudios para Firebase Storage/Firestore.
    return 'sincronizado';
  }
}
