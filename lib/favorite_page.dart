import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main.dart';


class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FruitProvider>(context);
    final favorites = provider.favoriteFruits;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Favorites",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.orange),
      ),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet! ❤️"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final fruit = favorites[index];
          return ListTile(
            leading: Image.asset(fruit.imagePath, width: 50, height: 50),
            title: Text(fruit.title),
            subtitle: Text(fruit.price),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => provider.removeFromFavorite(fruit),
            ),
          );
        },
      ),
    );
  }
}