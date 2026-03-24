import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:poke_api/models/pokemon_card.dart';

class PokemonViewModel extends ChangeNotifier {
  List<PokemonCard> _cards = [];
  bool _loading = false;
  String? _errorMessage;
  String _searchQuery = '';

  List<PokemonCard> get cards => _cards;
  bool get loading => _loading;
  String? get errorMessage => _errorMessage;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> fetchPokemonCards() async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      const url = 'https://api.pokemontcg.io/v2/cards?pageSize=20';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final decodedResponse = json.decode(response.body);
        final List list = decodedResponse['data'] ?? [];
        _cards = list.map((item) => PokemonCard.fromJson(item)).toList();
      }
    } catch (e) {
      _errorMessage = 'Erreur : $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> searchPokemon() async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final url =
          'https://api.pokemontcg.io/v2/cards?q=name:$_searchQuery*&pageSize=20';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final decodedResponse = json.decode(response.body);
        final List list = decodedResponse['data'] ?? [];
        _cards = list.map((item) => PokemonCard.fromJson(item)).toList();
      }
    } catch (e) {
      _errorMessage = 'Erreur : $e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
