import 'package:flutter/material.dart';
import 'package:poke_api/widgets/app_drawer.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Accueil Pokémon'),
        backgroundColor: Colors.red,
      ),
      drawer: AppDrawer(), // Ton nouveau drawer
      body: Center(child: Text('Bienvenue sur l\'app Pokémon TCG !')),
    );
  }
}
