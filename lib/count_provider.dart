import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CountProvider extends ChangeNotifier {
  int counter = 0;

  Future<void> loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    counter = prefs.getInt('counter') ?? 0;
    notifyListeners();
  }

  Future<void> incrementar() async {
    counter++;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('counter', counter);
    notifyListeners();
  }
}