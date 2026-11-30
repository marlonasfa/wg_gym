import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleViewModel extends ChangeNotifier {
  static const _clave = 'idioma';
  final SharedPreferences _prefs;
  late Locale _locale;

  LocaleViewModel(this._prefs) {
    final guardado = _prefs.getString(_clave);
    _locale = Locale(guardado == 'en' ? 'en' : 'es');
  }

  Locale get locale => _locale;

  void cambiar(Locale nuevo) {
    if (nuevo == _locale) return;
    _locale = nuevo;
    _prefs.setString(_clave, nuevo.languageCode);
    notifyListeners();
  }
}