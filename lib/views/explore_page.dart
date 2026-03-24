import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:poke_api/viewmodels/pokemon_viewmodel.dart';
import 'package:poke_api/widgets/app_drawer.dart';

class ExplorePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Exploration Pokémon'),
        backgroundColor: Colors.red,
      ),
      drawer: AppDrawer(),
      body: Consumer<PokemonViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.cards.isEmpty &&
              !viewModel.loading &&
              viewModel.errorMessage == null) {
            Future.microtask(() => viewModel.fetchPokemonCards());
          }

          if (viewModel.loading) {
            return Center(child: CircularProgressIndicator());
          }

          if (viewModel.errorMessage != null) {
            return Center(child: Text(viewModel.errorMessage!));
          }

          return GridView.builder(
            padding: EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: viewModel.cards.length,
            itemBuilder: (context, index) {
              final card = viewModel.cards[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Expanded(
                      child: Image.network(
                        card.imageUrl,
                        fit: BoxFit.cover,
                        // Petit message en attendant que l'image charge
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(child: CircularProgressIndicator());
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        card.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
