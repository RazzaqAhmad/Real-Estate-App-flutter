class Property {
  final String id;
  final String title;
  final String location;
  final double price;
  final int matchPercentage;
  final String imageUrl;
  final List<String> tags;

  Property({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.matchPercentage,
    required this.imageUrl,
    required this.tags,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: json['id'],
      title: json['title'],
      location: json['location'],
      price: json['price'].toDouble(),
      matchPercentage: json['matchPercentage'],
      imageUrl: json['imageUrl'],
      tags: List<String>.from(json['tags']),
    );
  }
}
