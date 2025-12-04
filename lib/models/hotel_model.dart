import 'room_model.dart';

class RoomCategory {
  final String id;
  final String title;
  final int totalRooms;
  final int availableRooms;
  final double price;
  final String image;
  final List<Room> rooms;

  RoomCategory({
    required this.id,
    required this.title,
    required this.totalRooms,
    required this.availableRooms,
    required this.price,
    required this.image,
    required this.rooms,
  });
}

class Hotel {
  final String id;
  final String name;
  final String address;
  final String image;
  final List<RoomCategory> categories;

  Hotel({
    required this.id,
    required this.name,
    required this.address,
    required this.image,
    required this.categories,
  });
}
