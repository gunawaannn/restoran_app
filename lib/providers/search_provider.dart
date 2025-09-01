import 'package:flutter/foundation.dart';
import 'package:restoran_app/services/restaurant_api.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/utils/api_state.dart';

class SearchProvider extends ChangeNotifier {
  final _api = RestaurantApi();

  ApiState<List<RestaurantSummary>> state =
      const Idle<List<RestaurantSummary>>();

  Future<void> search(String q) async {
    if (q.isEmpty) {
      state = const Idle<List<RestaurantSummary>>();
      notifyListeners();
      return;
    }
    state = const Loading<List<RestaurantSummary>>();
    notifyListeners();
    try {
      final data = await _api.search(q);
      state = Success<List<RestaurantSummary>>(data);
    } catch (e) {
      state = Failure<List<RestaurantSummary>>(e.toString());
    }
    notifyListeners();
  }
}
