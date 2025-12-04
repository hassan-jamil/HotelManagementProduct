class Room {
  final String id;
  final String title;
  final String image;
  final double price;
  final bool available;

  Room({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    this.available = true,
  });
}
