import 'package:flutter/foundation.dart';

class TabProvider extends ChangeNotifier {
  int index = 0;
  void set(int i) {
    if (i == index) return;
    index = i;
    notifyListeners();
  }
}
