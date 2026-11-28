import 'package:flutter/material.dart';

class LocaleViewModel extends ChangeNotifier {
  Locale _locale = const Locale('es');

  Locale get locale => _locale;

  void cambiar(Locale nuevo) {
    if (nuevo == _locale) return;
    _locale = nuevo;
    notifyListeners();
  }
}