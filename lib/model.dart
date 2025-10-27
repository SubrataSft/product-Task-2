class Fruit {
  final String title;
  final String imagePath;
  final String price;
  final String category;
  bool isFavorite;

  Fruit({
    required this.title,
    required this.imagePath,
    required this.price,
    required this.category,
    this.isFavorite = false,
  });
}