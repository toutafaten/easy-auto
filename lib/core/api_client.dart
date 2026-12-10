import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'constants.dart';
import 'l10n.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => message;
}

class ApiClient {
  static String? _token;
  static String? get token => _token;
  static final loggedIn = ValueNotifier<bool>(false);

  static Future<void> init() async {
    _token = (await SharedPreferences.getInstance()).getString('token');
    loggedIn.value = _token != null;
  }

  static Future<void> setToken(String? t) async {
    _token = t;
    final p = await SharedPreferences.getInstance();
    t == null ? await p.remove('token') : await p.setString('token', t);
    loggedIn.value = t != null;
  }

  static Future<dynamic> call(String method, String route, {Map<String, String>? query, Map<String, dynamic>? body}) async {
    final uri = Uri.parse(apiBase).replace(queryParameters: {'r': route, ...?query});
    final headers = {'Content-Type': 'application/json', if (_token != null) 'X-Token': _token!};
    final enc = body == null ? null : jsonEncode(body);
    final http.Response res;
    try {
      res = switch (method) {
        'GET' => await http.get(uri, headers: headers),
        'POST' => await http.post(uri, headers: headers, body: enc),
        'PUT' => await http.put(uri, headers: headers, body: enc),
        _ => await http.delete(uri, headers: headers),
      };
    } catch (_) {
      throw ApiException(t('srv_down'));
    }
    final data = res.body.isEmpty ? null : jsonDecode(res.body);
    if (res.statusCode == 401 && route != 'login') await setToken(null);
    if (res.statusCode >= 400) throw ApiException((data is Map ? data['error'] : null) ?? t('err_generic', {'code': res.statusCode}));
    return data;
  }
}
