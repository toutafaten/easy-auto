class OrderModel {
  final String id, service, address, status, paymentMethod, vehicle, note;
  final num price;
  final bool paid, reviewed;
  final DateTime? date, scheduled;

  OrderModel({
    required this.id, required this.service, required this.address, required this.status,
    required this.paymentMethod, required this.vehicle, required this.note,
    required this.price, required this.paid, required this.reviewed,
    required this.date, required this.scheduled,
  });

  factory OrderModel.fromJson(Map<String, dynamic> j) => OrderModel(
        id: '${j['id']}',
        service: j['service'] ?? '',
        address: j['address'] ?? '',
        status: j['status'] ?? 'nouvelle',
        paymentMethod: j['payment_method'] ?? 'especes',
        vehicle: j['vehicle'] ?? '',
        note: j['note'] ?? '',
        price: num.tryParse('${j['price']}') ?? 0,
        paid: '${j['paid']}' == '1',
        reviewed: '${j['reviewed']}' == '1',
        date: DateTime.tryParse('${j['date']}'.replaceFirst(' ', 'T')),
        scheduled: DateTime.tryParse('${j['scheduled_at']}'.replaceFirst(' ', 'T')),
      );

  bool get canCancel => status == 'nouvelle' || status == 'confirmee';
  bool get canReview => status == 'terminee' && !reviewed;
}
