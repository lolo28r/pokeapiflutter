import 'package:flutter/material.dart';
import 'package:poke_api/models/pokemon_card.dart';

class DetailsPage extends StatelessWidget {
  final PokemonCard pokemon;

  DetailsPage({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pokemon.name), backgroundColor: Colors.red),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(pokemon.imageUrl),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Nom: ${pokemon.name}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text("ID: ${pokemon.id}"),
                  Text("PV (HP): ${pokemon.hp ?? 'N/A'}"),
                  Text("Rareté: ${pokemon.rarity ?? 'Inconnue'}"),
                  Text("Types: ${pokemon.types?.join(', ') ?? 'Aucun'}"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
