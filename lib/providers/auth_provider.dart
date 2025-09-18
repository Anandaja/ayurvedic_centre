import 'package:flutter/foundation.dart';
import '../data/repositories/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  String? _token;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;

  Future<bool> tryAutoLogin() async {
    _token = await _api.loadToken();
    return isAuthenticated;
  }

  Future<bool> login(String username, String password) async {
    final res = await _api.login(username, password);
    if (res == null) return false;
    final token = res['token'] ?? res['access_token'] ?? (res['data']?['token']);
    if (token != null) {
      _token = token.toString();
      _api.setToken(_token!);
      notifyListeners();
      return true;
    }
    return false;
  }

  String? get token => _token;
}
