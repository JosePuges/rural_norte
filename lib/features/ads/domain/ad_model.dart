class AdModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String location;
  final String imageUrl;
  final String category;
  final DateTime createdAt;

  const AdModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.imageUrl,
    required this.category,
    required this.createdAt,
  });
}
