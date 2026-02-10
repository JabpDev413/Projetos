import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/keys/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  String _token = "";
  String _mesa = "";
  bool _isAuth = false;

  final SharedPreferences _sharedPreferences;
  AuthProvider({required SharedPreferences sharedPreferences})
    : _sharedPreferences = sharedPreferences {
    if (_sharedPreferences.containsKey(Keys.token)) {
      _token = _sharedPreferences.getString(Keys.token) ?? "";

      final mesa = _sharedPreferences.getString(Keys.mesa);

      if (mesa != null && mesa.isNotEmpty) {
        _mesa = mesa;
      } else {
        _mesa = "";
      }

      _isAuth = _token.isNotEmpty;
    } else {
      _token = "";
      _mesa = "";
      _isAuth = false;
    }

    notifyListeners();
  }

  Future<void> salvarToken(String tokenRequest, String mesa) async {
    if (tokenRequest.isNotEmpty) {
      _token = tokenRequest;
      _isAuth = true;
      await _sharedPreferences.setString(Keys.token, tokenRequest);
      await _sharedPreferences.setString(Keys.mesa, mesa);
      notifyListeners();
    } else {
      _token = "";
      _mesa = "";
      _isAuth = false;
      await _sharedPreferences.remove(Keys.token);
      await _sharedPreferences.remove(Keys.mesa);
      notifyListeners();
    }
  }

  String get token => _token;
  bool get isAuth => _isAuth;
  String get mesa => _mesa;

  void limparSp() {
    _token = "";
    _mesa = "";
    _sharedPreferences.clear();
  }
}
