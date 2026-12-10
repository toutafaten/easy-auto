class UserModel {
  final String id, name, phone, email;
  final int ordersCount;
  UserModel({required this.id, required this.name, required this.phone, required this.email, required this.ordersCount});

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: '${j['id']}',
        name: j['name'] ?? '',
        phone: j['phone'] ?? '',
        email: j['email'] ?? '',
        ordersCount: int.tryParse('${j['orders_count']}') ?? 0,
      );
}
