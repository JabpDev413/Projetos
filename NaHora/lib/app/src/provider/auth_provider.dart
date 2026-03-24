import 'package:flutter/material.dart';
import 'package:nahora/app/core/keys/keys.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  String _token = "";
  UsuarioModel _usuarioModel = UsuarioModel();
  String _usuarioLogado = "";
  bool _isAuthenticated = false;

  final SharedPreferences _sharedPreferences;
  AuthProvider({required SharedPreferences sharedPreferences})
    : _sharedPreferences = sharedPreferences {
    if (_sharedPreferences.containsKey(Keys.token)) {
      _token = _sharedPreferences.getString(Keys.token) ?? "";
      _usuarioLogado = _sharedPreferences.getString(Keys.usuarioLogado) ?? "";
      final usuarioJson = _sharedPreferences.getString(Keys.userModel);
      if (usuarioJson != null && usuarioJson.isNotEmpty) {
        _usuarioModel = UsuarioModel.fromJson(usuarioJson);
      } else {
        _usuarioModel = UsuarioModel();
      }
      _isAuthenticated = _token.isNotEmpty;
    } else {
      _token = "";
      _usuarioModel = UsuarioModel();
      _isAuthenticated = false;
      _sharedPreferences.remove(Keys.token);
      _sharedPreferences.remove(Keys.userModel);
    }
    notifyListeners();
  }

  Future<void> salvarToken(String tokenRequest, UsuarioModel usuario) async {
    if (tokenRequest.isNotEmpty && usuario.email!.isNotEmpty) {
      _token = tokenRequest;
      _usuarioLogado = usuario.tipoUsuario!.name;
      _usuarioModel = usuario;
      _isAuthenticated = true;
      await _sharedPreferences.setString(Keys.token, tokenRequest);
      await _sharedPreferences.setString(
        Keys.usuarioLogado,
        usuario.tipoUsuario!.name,
      );
      _usuarioModel = usuario;
      await _sharedPreferences.setString(Keys.userModel, usuario.toJson());
      notifyListeners();
    } else {
      _token = "";
      _isAuthenticated = false;
      await _sharedPreferences.remove(Keys.token);
      await _sharedPreferences.remove(Keys.userModel);
      notifyListeners();
    }
  }

  String get token => _token;
  String get usuarioLogado => _usuarioLogado;
  bool get isAuth => _isAuthenticated;
  UsuarioModel get usuarioModel => _usuarioModel;

  Future<void> logout() async {
    _isAuthenticated = false;
    _token = "";
    // _usuarioLogado = "";
    _usuarioModel = UsuarioModel();
    // await _sharedPreferences.remove(Keys.usuarioLogado);
    await _sharedPreferences.remove(Keys.token);
    await _sharedPreferences.remove(Keys.userModel);
    await _sharedPreferences.clear();
    notifyListeners();
  }
}
