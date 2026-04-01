import 'package:ecommerce/core/keys/keys.dart';
import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';
import 'package:ecommerce/src/enuns/role_enum.dart';
import 'package:ecommerce/src/models/usuario_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  final SharedPreferences _sharedPreferences;

  String? _token;
  UsuarioModel? _usuario;
  RoleEnum? _role;
  bool _isAuthenticated = false;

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
      _isAuthenticated = true;
    } else {
      _token = null;
      _role = null;
      _usuario = null;
      _sharedPreferences.clear();
      _isAuthenticated = false;
    }
    notifyListeners();
  }

  String? get token => _token;
  UsuarioModel? get usuario => _usuario;
  RoleEnum? get role => _role;
  bool get isAuthenticated => _isAuthenticated;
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
    _isAuthenticated = false;

    await _sharedPreferences.clear();

    notifyListeners();
  }
}
