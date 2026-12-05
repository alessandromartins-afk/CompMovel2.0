import 'package:flutter/material.dart';
import '../models/pokemon.dart';
class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;
  final int etapa;
  final VoidCallback? onPlay;
  const PokemonCard({super.key, required this.pokemon, required this.etapa, this.onPlay});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
    Text(pokemon.name, style: Theme.of(context).textTheme.headlineMedium),
    if (etapa >= 2) Text('Número: ${pokemon.id}'),
    if (etapa >= 3 && pokemon.imageUrl.isNotEmpty) Image.network(pokemon.imageUrl, height: 220, errorBuilder: (_, __, ___) => const Text('Imagem indisponível')),
    if (etapa >= 6) ElevatedButton.icon(onPressed: pokemon.cryUrl.isEmpty ? null : onPlay, icon: const Icon(Icons.volume_up), label: const Text('Tocar som')),
  ])));
}
