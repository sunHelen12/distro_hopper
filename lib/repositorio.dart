import 'dart:convert';

import 'package:distro_hopper/api.dart';
import 'package:distro_hopper/modelos/distro.dart';
import 'package:distro_hopper/modelos/teste.dart';
import 'package:http/http.dart' as http;

// Resultado de uma página de distros vinda da API
class PaginaDistros {
  final List<Distro> distros;
  final bool temMais;
  const PaginaDistros(this.distros, this.temMais);
}

// Cliente HTTP dos microsserviços. Substitui a leitura dos JSONs locais
// (rootBundle): agora TODOS os dados vêm do back-end em containers.
class Repositorio {
  // ----- Serviço de DISTROS (porta 3001) -----

  // GET /distros com paginação e busca (o lazy-loading acontece aqui)
  static Future<PaginaDistros> buscarDistros({
    int pagina = 1,
    int limite = 4,
    String busca = '',
  }) async {
    final uri = Uri.parse('${Api.distros}/distros').replace(queryParameters: {
      'pagina': '$pagina',
      'limite': '$limite',
      'busca': busca,
    });
    final resp = await http.get(uri);
    if (resp.statusCode != 200) throw Exception('Erro ao buscar distros');

    final dados = jsonDecode(resp.body);
    return PaginaDistros(
      (dados['distros'] as List).map((item) => Distro.fromJson(item)).toList(),
      dados['temMais'] as bool,
    );
  }

  // GET /distros/:id — usado para as distros dos testes que ainda
  // não foram carregadas na lista paginada
  static Future<Distro> buscarDistro(int id) async {
    final resp = await http.get(Uri.parse('${Api.distros}/distros/$id'));
    if (resp.statusCode != 200) throw Exception('Distro não encontrada');
    return Distro.fromJson(jsonDecode(resp.body));
  }

  // ----- Serviço de TESTES (porta 3002) -----

  // GET /testes?email=... — só os testes do usuário logado
  static Future<List<Teste>> carregarTestes(String email) async {
    final uri = Uri.parse('${Api.testes}/testes')
        .replace(queryParameters: {'email': email});
    final resp = await http.get(uri);
    if (resp.statusCode != 200) throw Exception('Erro ao buscar testes');

    return (jsonDecode(resp.body) as List)
        .map((item) => Teste.fromJson(item))
        .toList();
  }

  // POST /testes — o back-end gera o id e a data; a API devolve o teste pronto
  static Future<Teste> criarTeste({
    required int idDistro,
    required String emailUsuario,
    int nota = 0,
    String comentario = '',
    String ambiente = '',
    String versao = '',
  }) async {
    final resp = await http.post(
      Uri.parse('${Api.testes}/testes'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'idDistro': idDistro,
        'usuario': emailUsuario,
        'nota': nota,
        'comentario': comentario,
        'ambiente': ambiente,
        'versao': versao,
      }),
    );
    if (resp.statusCode != 201) throw Exception('Erro ao salvar teste');
    return Teste.fromJson(jsonDecode(resp.body));
  }

  // DELETE /testes/:id?email=...
  static Future<void> removerTeste(int id, String email) async {
    final uri = Uri.parse('${Api.testes}/testes/$id')
        .replace(queryParameters: {'email': email});
    final resp = await http.delete(uri);
    if (resp.statusCode != 204) throw Exception('Erro ao remover teste');
  }
}
