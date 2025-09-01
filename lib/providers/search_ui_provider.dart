import 'package:flutter/foundation.dart';

class SearchUiProvider extends ChangeNotifier {
  String query = '';
  void setQuery(String v) {
    if (v == query) return;
    query = v;
    notifyListeners();
  }

  void clear() {
    if (query.isEmpty) return;
    query = '';
    notifyListeners();
  }
}
