import 'package:flutter/material.dart';
import 'package:restoran_app/models/restaurant.dart';

class RestaurantListItem extends StatelessWidget {
  final RestaurantSummary item;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback onFavTap;

  const RestaurantListItem({
    super.key,
    required this.item,
    required this.onTap,
    required this.isFavorite,
    required this.onFavTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final imgUrl =
        'https://restaurant-api.dicoding.dev/images/medium/${item.pictureId}';

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 112, // tinggi item
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: kElevationToShadow[1],
        ),
        child: Row(
          children: [
            // thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 1, // 1:1
                child: Image.network(
                  imgUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.restaurant_menu, size: 32),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // info
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // nama
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 6),

                  // rating bintang
                  Row(
                    children: [
                      ...List.generate(
                        5,
                        (i) => Icon(
                          i + 1 <= item.rating.round()
                              ? Icons.star
                              : Icons.star_border,
                          size: 16,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(item.rating.toStringAsFixed(1),
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // kota
                  Row(
                    children: [
                      const Icon(Icons.place, size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          item.city,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // tombol favorit kecil
            IconButton(
              onPressed: onFavTap,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : null,
                size: 20,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              visualDensity: VisualDensity.compact,
              tooltip: isFavorite ? 'Hapus dari favorit' : 'Simpan ke favorit',
            ),
          ],
        ),
      ),
    );
  }
}
