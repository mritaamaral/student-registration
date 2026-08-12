import 'package:postgres/postgres.dart';
import 'neon_db.dart';

class AlunoService {
  static Future<List<Map<String, String>>> listarAlunos() async {
    final conn = await NeonDatabase.connect();

    try {
      final resultado = await conn.execute(
        'SELECT nome, email, curso, turma FROM alunos ORDER BY nome',
      );

      return resultado.map((linha) {
        return {
          'nome': linha[0].toString(),
          'email': linha[1].toString(),
          'curso': linha[2].toString(),
          'turma': linha[3].toString(),
        };
      }).toList();
    } finally {
      await conn.close();
    }
  }

  static Future<bool> cadastrarAluno({
    required String nome,
    required String email,
    required String curso,
    required String turma,
}) async{
    final conn = await NeonDatabase.connect();

    try {
      await conn.execute(
        Sql.named(
          'INSERT INTO alunos (nome, email, curso, turma) '
              'VALUES (@nome, @email, @curso, @turma)',
        ),
        parameters: {
          'nome': nome,
          'email': email,
          'curso': curso,
          'turma': turma,
        },
      );

      return true;
    } catch (_) {
      return false;
    } finally {
      await conn.close();
    }
  }
}