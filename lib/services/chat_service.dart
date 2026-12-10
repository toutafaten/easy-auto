import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_client.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/service_model.dart';

class ChatMessage {
  final bool fromUser;
  final String text;
  final bool isError;
  const ChatMessage(this.text, {this.fromUser = false, this.isError = false});
}

/// Parle à chat.php (même dossier que api.php). La clé IA reste sur le serveur.
class ChatService {
  static String get _url => apiBase.replaceFirst(RegExp(r'api\.php.*$'), 'chat.php');

  Future<String> ask(List<ChatMessage> history, List<ServiceModel> services) async {
    final msgs = history
        .where((m) => !m.isError)
        .map((m) => {'role': m.fromUser ? 'user' : 'assistant', 'content': m.text})
        .toList();
    final recent = msgs.length > 12 ? msgs.sublist(msgs.length - 12) : msgs;
    final res = await http
        .post(
          Uri.parse(_url),
          headers: {'Content-Type': 'application/json', if (ApiClient.token != null) 'X-Token': ApiClient.token!},
          body: jsonEncode({
            'lang': L10n.lang.value,
            'messages': recent,
            'services': services.map((s) => {'name': s.name, 'price': s.price, 'category': s.category}).toList(),
          }),
        )
        .timeout(const Duration(seconds: 40));
    dynamic data;
    try {
      data = res.body.isEmpty ? null : jsonDecode(res.body);
    } catch (_) {
      throw Exception('Réponse invalide du serveur (HTTP ${res.statusCode}) : chat.php est-il bien dans le dossier easy_auto_api ?');
    }
    if (res.statusCode >= 400 || data is! Map || data['reply'] == null) {
      throw Exception(data is Map ? '${data['error']}' : 'HTTP ${res.statusCode}');
    }
    return '${data['reply']}'.trim();
  }
}
