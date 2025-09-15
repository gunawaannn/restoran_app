import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restoran_app/providers/search_provider.dart';
import 'package:restoran_app/providers/search_ui_provider.dart';
import 'package:restoran_app/providers/favorites_provider.dart';
import 'package:restoran_app/utils/api_state.dart';
import 'package:restoran_app/widgets/restaurant_list_item.dart';
import 'package:restoran_app/screens/restaurant_detail_screen.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/utils/error_mapper.dart';
import 'package:restoran_app/widgets/error_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SearchUiProvider(),
      child: Builder(builder: (context) {
        final ui = context.watch<SearchUiProvider>();
        final st = context.watch<SearchProvider>().state;
        final fav = context.watch<FavoritesProvider>();

        return Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Cari restoran...',
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (ui.query.isNotEmpty)
                        IconButton(
                          tooltip: 'Bersihkan',
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _controller.clear();
                            context.read<SearchUiProvider>().clear();
                            context
                                .read<SearchProvider>()
                                .search(''); // reset hasil
                          },
                        ),
                      IconButton(
                        tooltip: 'Cari',
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () =>
                            context.read<SearchProvider>().search(ui.query),
                      ),
                    ],
                  ),
                ),
                onChanged: (v) => context.read<SearchUiProvider>().setQuery(v),
                onSubmitted: (q) => context.read<SearchProvider>().search(q),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: () {
                  if (st is Idle<List<RestaurantSummary>>) {
                    return const Center(
                        child: Text('Masukkan kata kunci untuk mencari.'));
                  } else if (st is Loading<List<RestaurantSummary>>) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (st is Failure<List<RestaurantSummary>>) {
                    return ErrorView(
                      message: friendlyError(st.message),
                      onRetry: () =>
                          context.read<SearchProvider>().search(ui.query),
                      icon: Icons.search_off,
                    );
                  } else if (st is Success<List<RestaurantSummary>>) {
                    final items = st.data;
                    if (items.isEmpty) {
                      return const Center(child: Text('Tidak ada hasil.'));
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final it = items[i];
                        return RestaurantListItem(
                          item: it,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RestaurantDetailScreen(restaurantId: it.id),
                            ),
                          ),
                          isFavorite: fav.isFavorite(it.id),
                          onFavTap: () => fav.toggleFromSummary(it),
                        );
                      },
                    );
                  }
                  return const SizedBox();
                }(),
              ),
            ],
          ),
        );
      }),
    );
  }
}
