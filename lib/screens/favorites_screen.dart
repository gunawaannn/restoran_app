import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restoran_app/providers/favorites_provider.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/screens/restaurant_detail_screen.dart';
import 'package:restoran_app/widgets/restaurant_list_item.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoritesProvider>();
    final list = fav.items;

    if (list.isEmpty) {
      return const Center(child: Text('Belum ada restoran disukai.'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final f = list[i];
        final item = RestaurantSummary(
          id: f.id,
          name: f.name,
          city: f.city,
          rating: f.rating,
          pictureId: f.pictureId,
        );
        return RestaurantListItem(
          item: item,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RestaurantDetailScreen(restaurantId: f.id)),
          ),
          isFavorite: true,
          onFavTap: () => context.read<FavoritesProvider>().toggleItem(f),
        );
      },
    );
  }
}
