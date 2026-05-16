import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? get user => _auth.currentUser;
  bool get isLogged => user != null;

  Future<void> login(String email, String senha) async {
    await _auth.signInWithEmailAndPassword(email: email, password: senha);
    notifyListeners();
  }

  Future<void> logout() async {
    await _auth.signOut();
    notifyListeners();
  }

  Future<void> createInterviewer(String email, String senha) async {
    await _auth.createUserWithEmailAndPassword(email: email, password: senha);
  }
}
