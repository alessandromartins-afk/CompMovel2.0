import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/pokemon.dart';
import '../services/pokemon_service.dart';
import '../widgets/pokemon_card.dart';
class PokemonScreen extends StatefulWidget {
  final int etapa;
  const PokemonScreen({super.key, required this.etapa});
  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}
class _PokemonScreenState extends State<PokemonScreen> {
  final controller = TextEditingController();
  final player = AudioPlayer();
  final service = PokemonService();
  Pokemon? pokemon;
  bool loading = false;
  String error = '';
  @override
  void initState() {
    super.initState();
    if (widget.etapa >= 7) search('25');
  }
  Future<void> search(String term) async {
    if (loading || term.trim().isEmpty) return;
    setState(() { loading = true; error = ''; });
    try {
      final result = await service.fetchPokemon(term);
      if (!mounted) return;
      setState(() => pokemon = result);
    } catch (_) {
      if (!mounted) return;
      setState(() { pokemon = null; error = 'Erro ao buscar Pokémon.'; });
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }
  Future<void> play() async {
    final url = pokemon?.cryUrl ?? '';
    if (url.isEmpty) return;
    try { await player.stop(); if (!mounted) return; await player.play(UrlSource(url)); }
    catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível tocar o som.'))); }
  }
  @override
  void dispose() { controller.dispose(); player.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(widget.etapa == 8 ? 'Pokédex — desafio final' : 'Pokédex — exercício ${widget.etapa}')), body: ListView(padding: const EdgeInsets.all(16), children: [
    if (widget.etapa >= 4) TextField(controller: controller, decoration: const InputDecoration(labelText: 'Digite o nome ou número do Pokémon', border: OutlineInputBorder()), onSubmitted: search),
    ElevatedButton(onPressed: loading ? null : () => search(widget.etapa < 4 ? '1' : controller.text), child: Text(widget.etapa < 4 ? 'Buscar Pokémon 1' : 'Buscar')),
    if (loading) const Center(child: CircularProgressIndicator()),
    if (error.isNotEmpty && widget.etapa >= 5) Text(error),
    if (!loading && pokemon != null) PokemonCard(pokemon: pokemon!, etapa: widget.etapa, onPlay: play),
    if (widget.etapa == 8) Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      ElevatedButton(onPressed: loading || pokemon == null || pokemon!.id <= 1 ? null : () => search('${pokemon!.id - 1}'), child: const Text('Anterior')),
      ElevatedButton(onPressed: loading || pokemon == null ? null : () => search('${pokemon!.id + 1}'), child: const Text('Próximo')),
    ]),
  ]));
}
