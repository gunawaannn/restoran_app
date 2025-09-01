import 'package:flutter/foundation.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/services/restaurant_api.dart';
import 'package:restoran_app/utils/api_state.dart';

class RestaurantListProvider extends ChangeNotifier {
  // ⬇️ sebelumnya: final _api = RestaurantApi();
  final RestaurantApi _api;
  ApiState<List<RestaurantSummary>> state = const Idle();

  // ⬇️ konstruktor baru (tetap bisa dipakai tanpa argumen di app)
  RestaurantListProvider({RestaurantApi? api}) : _api = api ?? RestaurantApi();

  Future<void> load() async {
    state = const Loading();
    notifyListeners();
    try {
      final data = await _api.fetchList(); // memanggil API
      state = Success(data);
    } catch (e) {
      state = Failure(e.toString());
    }
    notifyListeners();
  }
}
