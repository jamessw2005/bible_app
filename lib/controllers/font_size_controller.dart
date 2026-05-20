import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FontSizeController extends ChangeNotifier {

  double fontSize = 22;

  FontSizeController() {

    loadFontSize();

  }

  increase() {

    fontSize += 2;
    saveFontSize();
    notifyListeners();

  }

  decrease() {

    if (fontSize > 16) {

      fontSize -= 2;
      saveFontSize();
      notifyListeners();

    }

  }

  saveFontSize() async {

    final prefs = await SharedPreferences.getInstance();

    prefs.setDouble("fontSize", fontSize);

  }

  loadFontSize() async {

    final prefs = await SharedPreferences.getInstance();

    fontSize = prefs.getDouble("fontSize") ?? 22;

    notifyListeners();

  }

}