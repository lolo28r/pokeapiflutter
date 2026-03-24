import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:poke_api/views/home_page.dart';
import 'package:poke_api/viewmodels/pokemon_viewmodel.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => PokemonViewModel(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokemon TCG',
      theme: ThemeData(primarySwatch: Colors.red, useMaterial3: true),
      home: HomePage(),
    );
  }
}
