import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:poke_api/viewmodels/pokemon_viewmodel.dart';
import 'package:poke_api/widgets/app_drawer.dart';
import 'package:poke_api/views/details_page.dart';

class SearchPage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PokemonViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Recherche')),
      drawer: AppDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Nom du Pokémon...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    viewModel.setSearchQuery(_controller.text);
                    viewModel.searchPokemon();
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: viewModel.loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: viewModel.cards.length,
                    itemBuilder: (context, index) {
                      final pokemon = viewModel.cards[index];
                      return ListTile(
                        leading: Image.network(pokemon.imageUrl),
                        title: Text(pokemon.name),
                        subtitle: Text(pokemon.id),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailsPage(pokemon: pokemon),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
