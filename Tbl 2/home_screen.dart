import 'package:flutter/material.dart';
import 'mensagem_lifecycle_screen.dart';
import 'pokemon_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const nomes = ['Nome do Pokémon 1', 'Nome e número', 'Imagem oficial', 'Busca por nome ou número', 'Tratamento de erro', 'Som do Pokémon', 'Busca inicial no initState', 'Anterior e Próximo'];
    return Scaffold(appBar: AppBar(title: const Text('TBL 02 — Ciclo de vida e Pokédex')), body: ListView(children: [
      ListTile(title: const Text('Atividade prática — Ciclo de vida'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MensagemLifecycleScreen()))),
      for (int i = 0; i < nomes.length; i++) ListTile(title: Text('${i+1}. ${nomes[i]}'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PokemonScreen(etapa: i+1)))),
    ]));
  }
}
