import 'package:flutter/foundation.dart';
import 'package:restoran_app/services/restaurant_api.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/utils/api_state.dart';

class FavoriteListProvider extends ChangeNotifier {
  final _api = RestaurantApi();

  // state untuk UI (loading/sukses/error)
  ApiState<List<RestaurantSummary>> state =
      const Idle<List<RestaurantSummary>>();

  String _lastKey = '';

  Future<void> loadIds(List<String> ids) async {
    final key = ids.join(',');
    if (key == _lastKey && state is Success<List<RestaurantSummary>>) return;
    _lastKey = key;

    if (ids.isEmpty) {
      state = const Success<List<RestaurantSummary>>([]);
      notifyListeners();
      return;
    }

    state = const Loading<List<RestaurantSummary>>();
    notifyListeners();

    try {
      final details = await Future.wait(ids.map(_api.fetchDetail));
      final items = details
          .map((d) => RestaurantSummary(
                id: d.id,
                name: d.name,
                city: d.city,
                rating: d.rating,
                pictureId: d.pictureId,
              ))
          .toList();

      state = Success<List<RestaurantSummary>>(items);
    } catch (e) {
      state = Failure<List<RestaurantSummary>>(e.toString());
    }

    notifyListeners();
  }
}
