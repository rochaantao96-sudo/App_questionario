enum UserRole { admin, interviewer }
enum QuestionType { shortText, longText, number, date, singleChoice, multiChoice, photo, audio, gps, speciesTable }
enum SyncStatus { pending, syncing, synced, error }

class AppUser {
  final String uid;
  final String nome;
  final String email;
  final UserRole role;
  final bool ativo;
  AppUser({required this.uid, required this.nome, required this.email, required this.role, required this.ativo});
  Map<String, dynamic> toMap() => {
        'uid': uid,
        'nome': nome,
        'email': email,
        'role': role.name,
        'ativo': ativo,
        'createdAt': DateTime.now().toUtc(),
      };
}

class Questionnaire {
  final String id; final String titulo; final String descricao; final bool ativo;
  Questionnaire({required this.id, required this.titulo, required this.descricao, this.ativo = true});
}

class Question {
  final String id; final String questionnaireId; final String texto; final QuestionType tipo; final bool obrigatoria; final int ordem; final List<String> opcoes;
  Question({required this.id, required this.questionnaireId, required this.texto, required this.tipo, required this.obrigatoria, required this.ordem, this.opcoes = const []});
}
