import 'package:flutter/foundation.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/services/restaurant_api.dart';
import 'package:restoran_app/utils/api_state.dart';

class RestaurantDetailProvider extends ChangeNotifier {
  final _api = RestaurantApi();

  ApiState<RestaurantDetail> state = const Idle<RestaurantDetail>();

  Future<void> load(String id) async {
    state = const Loading<RestaurantDetail>();
    notifyListeners();
    try {
      final data = await _api.fetchDetail(id);
      state = Success<RestaurantDetail>(data);
    } catch (e, st) {
      if (kDebugMode) {
        print('RestaurantDetail error: $e\n$st');
      }
      state = Failure<RestaurantDetail>(e.toString());
    }
    notifyListeners();
  }
}
