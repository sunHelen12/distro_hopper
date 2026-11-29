import 'dart:convert';

import 'package:distro_hopper/api.dart';
import 'package:distro_hopper/usuario.dart';
import 'package:http/http.dart' as http;

// Autenticação via serviço de USUÁRIOS (porta 3003).
// As contas não ficam mais fixas no código: vêm do banco.
class Autenticador {
  // Contas que alimentam o diálogo "Escolha uma conta"
  static Future<List<Usuario>> listarContas() async {
    final resp = await http.get(Uri.parse('${Api.usuarios}/usuarios'));
    if (resp.statusCode != 200) throw Exception('Erro ao listar contas');

    return (jsonDecode(resp.body) as List)
        .map((item) => Usuario(item['nome'], item['email']))
        .toList();
  }

  // POST /login — devolve o usuário se a conta existir, senão null
  static Future<Usuario?> login(Usuario conta) async {
    final resp = await http.post(
      Uri.parse('${Api.usuarios}/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': conta.email}),
    );
    if (resp.statusCode != 200) return null;

    final dados = jsonDecode(resp.body);
    return Usuario(dados['nome'], dados['email']);
  }

  // Não há sessão no servidor: logout é só local
  static Future<void> logout() async {}
}
