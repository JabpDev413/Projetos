import 'dart:convert';

import 'package:ecommerce/core/keys/keys.dart';
import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';
import 'package:ecommerce/src/enuns/role_enum.dart';
import 'package:ecommerce/src/models/categorias_model.dart';
import 'package:ecommerce/src/models/usuario_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  final SharedPreferences _sharedPreferences;

  String? _token;
  UsuarioModel? _usuario;
  List<CategoriasModel>? _categoria;
  RoleEnum? _role;
  bool _isAuthenticated = false;
  int _indiceAtual = 0;

  AuthProvider({required SharedPreferences sharedPreferences})
    : _sharedPreferences = sharedPreferences {
    if (_sharedPreferences.containsKey(Keys.token)) {
      _token = _sharedPreferences.getString(Keys.token);
      _role = _sharedPreferences.getString(Keys.role) == RoleEnum.CUSTOMER.name
          ? RoleEnum.CUSTOMER
          : RoleEnum.SELLER;
      _usuario = UsuarioModel.fromJson(
        _sharedPreferences.getString(Keys.userModel)!,
      );
      _categoria = _sharedPreferences.containsKey(Keys.categoria)
          ? [
              CategoriasModel.fromJson(
                _sharedPreferences.getString(Keys.categoria)!,
              ),
            ]
          : null;

      _isAuthenticated = true;
    } else {
      _token = null;
      _role = null;
      _usuario = null;
      _categoria = null;
      _isAuthenticated = false;
      _sharedPreferences.clear();
      _isAuthenticated = false;
    }
    notifyListeners();
  }

  String? get token => _token;
  UsuarioModel? get usuario => _usuario;
  RoleEnum? get role => _role;
  bool get isAuthenticated => _isAuthenticated;
  List<CategoriasModel>? get categoria => _categoria;
  int get indiceAtual => _indiceAtual;

  Future<void> setAuthData({required UserTokenDtoResponse usuario}) async {
    if (usuario.token.isNotEmpty) {
      _token = usuario.token;
      _role = usuario.role;
      _usuario = UsuarioModel(
        name: usuario.name,
        role: usuario.role.name,
        avatar: usuario.avatar,
        email: usuario.email,
        password: "",
        taxId: usuario.taxId,
        ativeStore: usuario.ativeStore,
        nameStore: usuario.nameStore,
        endereco: usuario.endereco,
        telefone: usuario.telefone,
        alertEmail: usuario.alertEmail,
        alertPushNotification: usuario.alertPushNotification,
      );
      _isAuthenticated = true;

      await _sharedPreferences.setString(Keys.token, _token ?? "");
      await _sharedPreferences.setString(Keys.role, _role!.name);
      await _sharedPreferences.setString(Keys.userModel, usuario.toJson());
    } else {
      _token = null;
      _role = null;
      _usuario = null;
      _isAuthenticated = false;
      await _sharedPreferences.clear();
    }

    notifyListeners();
  }

  Future<void> clearAuthData() async {
    _token = null;
    _role = null;
    _usuario = null;
    _categoria = null;
    _isAuthenticated = false;

    await _sharedPreferences.clear();

    notifyListeners();
  }

  Future<void> setCategoria({required List<CategoriasModel> categoria}) async {
    _categoria = categoria;

    // Converte a lista de objetos para uma lista de Maps e depois para String
    String jsonCategorias = jsonEncode(
      categoria.map((c) => c.toJson()).toList(),
    );

    await _sharedPreferences.setString(Keys.categoria, jsonCategorias);

    notifyListeners();
  }

  void mudarAba(int novoIndice) {
    _indiceAtual = novoIndice;
    notifyListeners(); // Isso faz a Home reconstruir
  }
}
