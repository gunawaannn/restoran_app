import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:restoran_app/providers/restaurant_list_provider.dart';
import 'package:restoran_app/services/restaurant_api.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/utils/api_state.dart';

class _MockRestaurantApi extends Mock implements RestaurantApi {}

void main() {
  late _MockRestaurantApi api;
  late RestaurantListProvider prov;

  setUp(() {
    api = _MockRestaurantApi();
    prov = RestaurantListProvider(api: api); // ⬅️ injeksi mock
  });

  test('State awal provider terdefinisi sebagai Idle', () {
    expect(prov.state, isA<Idle<List<RestaurantSummary>>>());
  });

  test('Berhasil: mengembalikan daftar restoran ketika API sukses', () async {
    final fake = <RestaurantSummary>[
      RestaurantSummary(
        id: 'r1',
        name: 'Resto A',
        city: 'Jakarta',
        rating: 4.5,
        pictureId: 'pic_a',
      ),
      RestaurantSummary(
        id: 'r2',
        name: 'Resto B',
        city: 'Bandung',
        rating: 4.0,
        pictureId: 'pic_b',
      ),
    ];

    when(() => api.fetchList()).thenAnswer((_) async => fake);

    await prov.load();

    expect(prov.state, isA<Success<List<RestaurantSummary>>>());
    final st = prov.state as Success<List<RestaurantSummary>>;
    expect(st.data, fake);
  });

  test('Gagal: mengembalikan kesalahan ketika API gagal', () async {
    when(() => api.fetchList()).thenThrow(Exception('network error'));

    await prov.load();

    expect(prov.state, isA<Failure<List<RestaurantSummary>>>());
    final st = prov.state as Failure<List<RestaurantSummary>>;
    expect(st.message, contains('network'));
  });
}
