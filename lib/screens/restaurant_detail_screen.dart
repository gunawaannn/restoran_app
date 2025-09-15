import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restoran_app/providers/restaurant_detail_provider.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/utils/api_state.dart';
import 'package:restoran_app/utils/error_mapper.dart';
import 'package:restoran_app/widgets/error_view.dart';
import 'package:restoran_app/widgets/expandable_text.dart';
import 'package:restoran_app/providers/favorites_provider.dart' as favprov;

class RestaurantDetailScreen extends StatelessWidget {
  final String restaurantId;
  const RestaurantDetailScreen({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RestaurantDetailProvider()..load(restaurantId),
      child: Builder(builder: (context) {
        final st = context.watch<RestaurantDetailProvider>().state;

        if (st is Loading<RestaurantDetail>) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }

        if (st is Failure<RestaurantDetail>) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorView(
              message: friendlyError(st.message),
              onRetry: () => context.read<RestaurantDetailProvider>().load(restaurantId),
              icon: Icons.wifi_off,
            ),
          );
        }

        if (st is Success<RestaurantDetail>) {
          final r = st.data;
          final img =
              'https://restaurant-api.dicoding.dev/images/medium/${r.pictureId}';
          final cs = Theme.of(context).colorScheme;

          return Scaffold(
            appBar: AppBar(
              title: Text(r.name),
              actions: [
                Consumer<favprov.FavoritesProvider>(
                  builder: (_, fav, __) {
                    final active = fav.isFavorite(r.id);
                    return IconButton(
                      icon: Icon(
                        active ? Icons.favorite : Icons.favorite_border,
                        color: active ? Colors.red : null,
                      ),
                      tooltip:
                          active ? 'Hapus dari favorit' : 'Simpan ke favorit',
                      onPressed: () => fav.toggleItem(
                        favprov.FavoriteItem(
                          id: r.id,
                          name: r.name,
                          city: r.city,
                          pictureId: r.pictureId,
                          rating: r.rating,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(img, fit: BoxFit.cover)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.place, size: 18),
                      const SizedBox(width: 6),
                      Expanded(
                        // mencegah overflow ke kanan
                        child: Text(
                          '${r.city} • ${r.address}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.star, size: 18, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(r.rating.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Deskripsi',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 8),
                  ExpandableText(
                    r.description,
                    trimLines: 6, // boleh 4–8 sesuai selera
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  const Text('Kategori',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: r.categories
                        .map<Widget>((c) => Chip(
                              label: Text(c.name),
                              // Material 3: gunakan 'color' agar aman dari deprecation
                              color: WidgetStatePropertyAll(
                                  cs.surfaceContainerHighest),
                              labelStyle: TextStyle(color: cs.onSurfaceVariant),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text('Menu Makanan',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: r.foods
                        .map<Widget>((m) => Chip(
                              label: Text(m.name),
                              color:
                                  WidgetStatePropertyAll(cs.primaryContainer),
                              labelStyle:
                                  TextStyle(color: cs.onPrimaryContainer),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text('Menu Minuman',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: r.drinks
                        .map<Widget>((m) => Chip(
                              label: Text(m.name),
                              color:
                                  WidgetStatePropertyAll(cs.secondaryContainer),
                              labelStyle:
                                  TextStyle(color: cs.onSecondaryContainer),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          );
        }

        return const SizedBox();
      }),
    );
  }
}
