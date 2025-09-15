import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restoran_app/providers/favorites_provider.dart';
import 'package:restoran_app/providers/restaurant_list_provider.dart';
import 'package:restoran_app/providers/theme_provider.dart';
import 'package:restoran_app/screens/restaurant_detail_screen.dart';
import 'package:restoran_app/screens/search_screen.dart';
import 'package:restoran_app/models/restaurant.dart';
import 'package:restoran_app/utils/api_state.dart';
import 'package:restoran_app/providers/search_provider.dart';
import 'package:restoran_app/screens/favorites_screen.dart';
import 'package:restoran_app/widgets/restaurant_list_item.dart';
import 'package:restoran_app/providers/tab_provider.dart';
import 'package:restoran_app/utils/error_mapper.dart';
import 'package:restoran_app/widgets/error_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final listProv = context.watch<RestaurantListProvider>();
    final fav = context.watch<FavoritesProvider>();

    Widget body;
    switch (listProv.state) {
      case Loading():
        body = const Center(child: CircularProgressIndicator());

      case Failure(message: final msg):
        body = ErrorView(
          message: friendlyError(msg),
          onRetry: () => context.read<RestaurantListProvider>().load(),
          icon: Icons.cloud_off,
        );

      case Success<List<RestaurantSummary>>(data: final items):
        body = ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            final it = items[i];
            return RestaurantListItem(
              item: it,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => RestaurantDetailScreen(restaurantId: it.id)),
              ),
              isFavorite: fav.isFavorite(it.id),
              onFavTap: () => fav.toggleFromSummary(it),
            );
          },
        );

      default:
        body = const SizedBox();
    }

    final tabs = <Widget>[
      body,
      ChangeNotifierProvider(
        create: (_) => SearchProvider(),
        child: const SearchScreen(),
      ),
      const FavoritesScreen(),
    ];

    final tabIndex = context.watch<TabProvider>().index;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Restoran App'),
        actions: [
          IconButton(
            tooltip: 'Toggle Theme',
            onPressed: () => context.read<ThemeProvider>().toggle(),
            icon: const Icon(Icons.brightness_6),
          ),
          IconButton(
            onPressed: () => context.read<RestaurantListProvider>().load(),
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: tabs[tabIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabIndex,
        onDestinationSelected: (i) => context.read<TabProvider>().set(i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.restaurant), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Cari'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorit'),
        ],
      ),
    );
  }
}
