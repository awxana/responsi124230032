import 'package:flutter/material.dart';
import '../services/favorite_service.dart';
import 'details.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  List favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final data = await FavoriteService.getFavorites();
    setState(() => favorites = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favorites.isEmpty
          ? const Center(child: Text("Belum ada favorit"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, i) {
                final r = favorites[i];
                return ListTile(
                  leading: Image.network(
                    "https://restaurant-api.dicoding.dev/images/small/${r['image']}",
                  ),
                  title: Text(r['name']),
                  subtitle: Text(r['city']),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await FavoriteService.removeFavorite(r['id']);
                      loadFavorites();
                    },
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RestaurantDetailPage(id: r['id'])),
                  ),
                );
              },
            ),
    );
  }
}
