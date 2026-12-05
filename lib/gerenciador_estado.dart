import 'package:distro_hopper/modelos/distro.dart';
import 'package:distro_hopper/modelos/teste.dart';
import 'package:distro_hopper/repositorio.dart';
import 'package:distro_hopper/usuario.dart';
import 'package:flutter/material.dart';

enum EmExibicao { telaDistros, telaDetalhes, telaMeusTestes }

class GerenciadorEstado extends ChangeNotifier {
  EmExibicao _exibicao = EmExibicao.telaDistros;
  EmExibicao get exibicao => _exibicao;

  int _idDistro = -1;
  int get idDistro => _idDistro;

  bool _carregando = true;
  bool get carregando => _carregando;

  String? _erro;
  String? get erro => _erro;

  // ----- Lista paginada de distros (lazy-loading via API) -----
  static const int _limitePorPagina = 4;
  final List<Distro> _distros = [];
  List<Distro> get distros => _distros;

  int _pagina = 1;
  bool _temMais = true;
  bool get temMais => _temMais;
  bool _carregandoMais = false;
  bool get carregandoMais => _carregandoMais;

  String _busca = '';
  String get busca => _busca;

  // Cache por id: permite abrir detalhes/MeusTestes mesmo de distros
  // que ainda não apareceram na lista paginada
  final Map<int, Distro> _distrosPorId = {};

  List<Teste> _testes = [];
  List<Teste> get testes =>
      _testes.where((t) => t.emailUsuario == _usuario?.email).toList();

  Usuario? _usuario;
  Usuario? get usuario => _usuario;
  bool get logado => _usuario != null;

  // Chamado na abertura do app: carrega só a PRIMEIRA página
  Future<void> carregarDados() async {
    await _carregarPagina();
  }

  Future<void> _carregarPagina() async {
    try {
      final resposta = await Repositorio.buscarDistros(
        pagina: _pagina,
        limite: _limitePorPagina,
        busca: _busca,
      );
      _distros.addAll(resposta.distros);
      for (final d in resposta.distros) {
        _distrosPorId[d.id] = d;
      }
      _temMais = resposta.temMais;
      _erro = null;
    } catch (_) {
      _erro = 'Não foi possível falar com o back-end. '
          'Verifique se os containers estão rodando.';
    }
    _carregando = false;
    _carregandoMais = false;
    notifyListeners();
  }

  // Chamado quando o usuário rola a lista até o fim
  Future<void> carregarMaisDistros() async {
    if (_carregando || _carregandoMais || !_temMais) return;
    _carregandoMais = true;
    _pagina++;
    notifyListeners();
    await _carregarPagina();
  }

  // A busca é feita no banco: recomeça da página 1 com o novo termo
  Future<void> atualizarBusca(String texto) async {
    _busca = texto;
    _pagina = 1;
    _distros.clear();
    _temMais = true;
    _carregandoMais = true; // mostra o indicador enquanto recarrega
    notifyListeners();
    await _carregarPagina();
  }

  void exibirDistros() {
    _exibicao = EmExibicao.telaDistros;
    notifyListeners();
  }

  void exibirDetalhes(int idDistro) {
    _exibicao = EmExibicao.telaDetalhes;
    _idDistro = idDistro;
    notifyListeners();
  }

  Future<void> exibirMeusTestes() async {
    if (!logado) return;

    // Garante em cache as distros dos testes do usuário
    for (final teste in _testes) {
      if (!_distrosPorId.containsKey(teste.idDistro)) {
        try {
          final distro = await Repositorio.buscarDistro(teste.idDistro);
          _distrosPorId[distro.id] = distro;
        } catch (_) {
          // Se falhar, o cartão daquele teste simplesmente não aparece
        }
      }
    }

    _exibicao = EmExibicao.telaMeusTestes;
    notifyListeners();
  }

  Future<void> login(Usuario? usuario) async {
    if (usuario == null) return;
    _usuario = usuario;
    // Os testes do usuário passam a vir do back-end no momento do login
    _testes = await Repositorio.carregarTestes(usuario.email);
    notifyListeners();
  }

  void logout() {
    _usuario = null;
    _testes = [];
    if (_exibicao == EmExibicao.telaMeusTestes) {
      _exibicao = EmExibicao.telaDistros;
    }
    notifyListeners();
  }

  Distro? distroPorId(int id) => _distrosPorId[id];

  Distro? get distroSelecionada => distroPorId(_idDistro);

  List<Teste> testesDaDistro(int idDistro) {
    final lista = testes.where((t) => t.idDistro == idDistro).toList();
    lista.sort((a, b) => b.data.compareTo(a.data));
    return lista;
  }

  Teste? testeDaDistro(int idDistro) {
    final lista = testesDaDistro(idDistro);
    return lista.isEmpty ? null : lista.first;
  }

  bool foiTestada(int idDistro) => testeDaDistro(idDistro) != null;

  Future<void> marcarTestada(int idDistro) async {
    if (!logado || foiTestada(idDistro)) return;

    // Grava no banco via API; o id e a data são gerados pelo back-end
    final novo = await Repositorio.criarTeste(
      idDistro: idDistro,
      emailUsuario: _usuario!.email,
    );
    _testes.add(novo);
    notifyListeners();
  }

  Future<void> avaliar(
    int idDistro,
    int nota,
    String comentario, {
    String ambiente = '',
    String versao = '',
  }) async {
    if (!logado) return;

    // Mesma regra de antes: apaga o "só testada" (nota 0, sem comentário)
    final placeholders = _testes
        .where((t) =>
            t.emailUsuario == _usuario!.email &&
            t.idDistro == idDistro &&
            t.nota == 0 &&
            t.comentario.isEmpty)
        .toList();
    for (final p in placeholders) {
      await Repositorio.removerTeste(p.id, _usuario!.email);
      _testes.remove(p);
    }

    final novo = await Repositorio.criarTeste(
      idDistro: idDistro,
      emailUsuario: _usuario!.email,
      nota: nota,
      comentario: comentario,
      ambiente: ambiente,
      versao: versao,
    );
    _testes.add(novo);
    notifyListeners();
  }

  Future<void> removerTeste(int idTeste) async {
    if (!logado) return;

    await Repositorio.removerTeste(idTeste, _usuario!.email);
    _testes.removeWhere((t) => t.id == idTeste);
    notifyListeners();
  }
}

late GerenciadorEstado estadoApp;
