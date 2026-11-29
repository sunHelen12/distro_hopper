import 'dart:async';

import 'package:distro_hopper/componentes/barra_app.dart';
import 'package:distro_hopper/componentes/cartao_distro.dart';
import 'package:distro_hopper/componentes/controles_usuario.dart';
import 'package:distro_hopper/gerenciador_estado.dart';
import 'package:distro_hopper/tema.dart';
import 'package:flutter/material.dart';

class Distros extends StatefulWidget {
  const Distros({super.key});

  @override
  State<Distros> createState() => _DistrosState();
}

class _DistrosState extends State<Distros> {
  final TextEditingController _campoBusca = TextEditingController();
  final ScrollController _rolagem = ScrollController();
  Timer? _debounce; // evita uma requisição a cada letra digitada

  @override
  void initState() {
    super.initState();
    // Quando a rolagem se aproxima do fim, pede a próxima página à API
    _rolagem.addListener(() {
      if (_rolagem.position.pixels >=
          _rolagem.position.maxScrollExtent - 200) {
        estadoApp.carregarMaisDistros();
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _rolagem.dispose();
    _campoBusca.dispose();
    super.dispose();
  }

  void _aoDigitar(String texto) {
    _debounce?.cancel();
    // Espera 400 ms sem digitar antes de consultar o back-end
    _debounce = Timer(const Duration(milliseconds: 400), () {
      estadoApp.atualizarBusca(texto);
    });
  }

  void _limpar() {
    _debounce?.cancel();
    _campoBusca.clear();
    estadoApp.atualizarBusca('');
  }

  @override
  Widget build(BuildContext context) {
    // Sem filtro local: quem filtra agora é o banco (parâmetro "busca")
    final distros = estadoApp.distros;

    Widget conteudo;
    if (estadoApp.erro != null && distros.isEmpty) {
      conteudo = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(estadoApp.erro!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => estadoApp.atualizarBusca(estadoApp.busca),
                child: const Text('Tentar novamente'),
              ),
            ],
          ),
        ),
      );
    } else if (distros.isEmpty && !estadoApp.carregandoMais) {
      conteudo = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Nenhuma distro encontrada para "${estadoApp.busca.trim()}".',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: CoresTux.cinza),
          ),
        ),
      );
    } else {
      conteudo = ListView.builder(
        controller: _rolagem,
        padding: const EdgeInsets.symmetric(vertical: 8),
        // +1 item no fim enquanto houver próxima página (ou carga em andamento)
        itemCount: distros.length +
            ((estadoApp.carregandoMais || estadoApp.temMais) ? 1 : 0),
        itemBuilder: (context, indice) {
          if (indice == distros.length) {
            // Se a última carga falhou, oferece nova tentativa em vez
            // de ficar pedindo página automaticamente em loop
            if (estadoApp.erro != null) {
              return Center(
                child: TextButton(
                  onPressed: () => estadoApp.carregarMaisDistros(),
                  child: const Text('Erro ao carregar. Tentar novamente'),
                ),
              );
            }
            // Se o indicador está VISÍVEL, já pede a próxima página:
            // cobre o caso da lista curta, que não preenche a tela
            // e portanto não gera gesto de rolagem para carregar mais
            WidgetsBinding.instance.addPostFrameCallback((_) {
              estadoApp.carregarMaisDistros();
            });
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return CartaoDistro(distro: distros[indice]);
        },
      );
    }

    return Scaffold(
      appBar: const BarraApp(acoes: [ControlesUsuario()]),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: _campoBusca,
              onChanged: _aoDigitar,
              decoration: InputDecoration(
                hintText: 'Pesquisar distro pelo nome',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _campoBusca.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Limpar',
                        icon: const Icon(Icons.close),
                        onPressed: _limpar,
                      ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          Expanded(child: conteudo),
        ],
      ),
    );
  }
}
