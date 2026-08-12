import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:postgres/postgres.dart';

import 'neon_db.dart';

class AuthService {
  static String _hashSenha(String senha) {
    final bytes = utf8.encode(senha);
    return sha256.convert(bytes).toString();
  }

  static Future<bool> validarLogin(String usuario, String senha) async {
    final conn = await NeonDatabase.connect();

    try {
      final senhaHash = _hashSenha(senha);

      final resultado = await conn.execute(
        Sql.named(
          'SELECT id FROM usuarios WHERE usuario = @usuario AND senha = @senha',
        ),
        parameters: {
          'usuario': usuario,
          'senha': senhaHash,
        },
      );

      return resultado.isNotEmpty;
    } finally {
      await conn.close();
    }
  }

  static Future<bool> cadastrarUsuario(String usuario, String senha) async {
    final conn = await NeonDatabase.connect();

    try {
      final senhaHash = _hashSenha(senha);

      await conn.execute(
        Sql.named(
          'INSERT INTO usuarios (usuario, senha) VALUES (@usuario, @senha)',
        ),
        parameters:  {
          'usuario': usuario,
          'senha': senhaHash,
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