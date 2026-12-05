import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';
class PokemonService {
  Future<Pokemon> fetchPokemon(String term) async {
    final url = Uri.https('pokeapi.co', '/api/v2/pokemon/${term.trim().toLowerCase()}');
    final response = await http.get(url).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw Exception('Pokémon não encontrado ou serviço indisponível.');
    return Pokemon.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}
