import 'package:flutter/foundation.dart';
import '../core/api_client.dart';
import '../models/order_model.dart';
import '../models/review_model.dart';
import '../models/service_model.dart';
import '../models/user_model.dart';

/// Utilisateur connecté (partagé entre les écrans).
class Session {
  static final user = ValueNotifier<UserModel?>(null);
  static Future<void> load() async => user.value = await ClientApi().me();
  static void clear() => user.value = null;
}

/// API côté CLIENT : même backend PHP, routes réservées au client connecté.
class ClientApi {
  Stream<T> _poll<T>(Future<T> Function() f) async* {
    while (true) {
      try {
        yield await f();
      } catch (e) {
        debugPrint('API: $e');
      }
      await Future.delayed(const Duration(seconds: 5));
    }
  }

  Future<List<T>> _list<T>(String route, T Function(Map<String, dynamic>) from) async {
    final data = await ApiClient.call('GET', route) as List;
    return data.map((e) => from(Map<String, dynamic>.from(e))).toList();
  }

  // Profil
  Future<UserModel> me() async => UserModel.fromJson(Map<String, dynamic>.from(await ApiClient.call('GET', 'me')));
  Future<void> updateMe({required String name, required String phone}) =>
      ApiClient.call('PUT', 'me', body: {'name': name, 'phone': phone});

  // Services (catalogue)
  Future<List<ServiceModel>> services() => _list('services', ServiceModel.fromJson);

  // Mes commandes
  Stream<List<OrderModel>> myOrders() => _poll(() => _list('my_orders', OrderModel.fromJson));

  Future<void> createOrder({
    required String serviceId,
    required String address,
    required DateTime scheduledAt,
    required String paymentMethod,
    String vehicle = '',
    String note = '',
  }) =>
      ApiClient.call('POST', 'my_orders', body: {
        'service_id': serviceId,
        'address': address,
        'scheduled_at': _sql(scheduledAt),
        'payment_method': paymentMethod,
        'vehicle': vehicle,
        'note': note,
      });

  Future<void> cancelOrder(String id) => ApiClient.call('PUT', 'my_orders', query: {'id': id}, body: {'status': 'annulee'});

  // Avis
  Future<List<ReviewModel>> reviews() => _list('reviews', ReviewModel.fromJson);

  Future<void> addReview({required int stars, required String comment, String? orderId}) =>
      ApiClient.call('POST', 'reviews', body: {'stars': stars, 'comment': comment, if (orderId != null) 'order_id': orderId});

  static String _sql(DateTime d) {
    String p(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${p(d.month)}-${p(d.day)} ${p(d.hour)}:${p(d.minute)}:00';
  }
}
