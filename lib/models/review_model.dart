class ReviewModel {
  final String id, comment, clientName;
  final int stars;
  final DateTime? date;
  ReviewModel({required this.id, required this.comment, required this.clientName, required this.stars, required this.date});

  factory ReviewModel.fromJson(Map<String, dynamic> j) => ReviewModel(
        id: '${j['id']}',
        comment: j['comment'] ?? '',
        clientName: j['client_name'] ?? 'Client',
        stars: int.tryParse('${j['stars']}') ?? 0,
        date: DateTime.tryParse('${j['date']}'.replaceFirst(' ', 'T')),
      );
}
