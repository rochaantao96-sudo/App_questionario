import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart';

class FirebaseService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get users => _db.collection('users');
  CollectionReference<Map<String, dynamic>> get questionnaires => _db.collection('questionnaires');
  CollectionReference<Map<String, dynamic>> get questions => _db.collection('questions');
  CollectionReference<Map<String, dynamic>> get interviews => _db.collection('interviews');
  CollectionReference<Map<String, dynamic>> get answers => _db.collection('answers');

  Future<void> createQuestionnaire(Questionnaire q, String uid) async {
    await questionnaires.doc(q.id).set({
      'id': q.id, 'titulo': q.titulo, 'descricao': q.descricao, 'ativo': q.ativo,
      'createdBy': uid, 'createdAt': FieldValue.serverTimestamp(), 'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> createQuestion(Question q) async {
    await questions.doc(q.id).set({
      'id': q.id, 'questionnaireId': q.questionnaireId, 'texto': q.texto, 'tipo': q.tipo.name,
      'obrigatoria': q.obrigatoria, 'ordem': q.ordem, 'opcoes': q.opcoes,
      'permitirAudio': true, 'permitirFoto': true, 'permitirGPS': true,
    });
  }
}
