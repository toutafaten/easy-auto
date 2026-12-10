class ServiceModel {
  final String id, name, category;
  final num price;
  ServiceModel({required this.id, required this.name, required this.category, required this.price});

  factory ServiceModel.fromJson(Map<String, dynamic> j) => ServiceModel(
        id: '${j['id']}',
        name: j['name'] ?? '',
        category: j['category'] ?? 'lavage',
        price: num.tryParse('${j['price']}') ?? 0,
      );
}
