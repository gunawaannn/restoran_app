import 'package:flutter/foundation.dart';
import 'package:restoran_app/db/favorites_db.dart';
import 'package:restoran_app/models/restaurant.dart';

class FavoriteItem {
  final String id, name, city, pictureId;
  final double rating;
  FavoriteItem({
    required this.id,
    required this.name,
    required this.city,
    required this.pictureId,
    required this.rating,
  });

  factory FavoriteItem.fromSummary(RestaurantSummary s) => FavoriteItem(
        id: s.id,
        name: s.name,
        city: s.city,
        pictureId: s.pictureId,
        rating: s.rating,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'city': city,
        'pictureId': pictureId,
        'rating': rating,
      };

  factory FavoriteItem.fromMap(Map<String, dynamic> m) => FavoriteItem(
        id: m['id'],
        name: m['name'],
        city: m['city'],
        pictureId: m['pictureId'],
        rating: (m['rating'] as num).toDouble(),
      );
}

class FavoritesProvider extends ChangeNotifier {
  final _db = FavoritesDb();

  List<FavoriteItem> _items = [];
  List<FavoriteItem> get items => _items;

  Future<void> load() async {
    final rows = await _db.getAll();
    _items = rows.map(FavoriteItem.fromMap).toList();
    notifyListeners();
  }

  bool isFavorite(String id) => _items.any((e) => e.id == id);

  Future<void> toggleFromSummary(RestaurantSummary s) async {
    if (isFavorite(s.id)) {
      await _db.delete(s.id);
    } else {
      await _db.upsert(FavoriteItem.fromSummary(s).toMap());
    }
    await load();
  }

  // untuk halaman detail (punya data lengkap)
  Future<void> toggleItem(FavoriteItem it) async {
    if (isFavorite(it.id)) {
      await _db.delete(it.id);
    } else {
      await _db.upsert(it.toMap());
    }
    await load();
  }
}
