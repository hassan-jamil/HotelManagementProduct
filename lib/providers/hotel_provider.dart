import 'package:flutter/material.dart';
import '../models/hotel_model.dart';
import '../services/mock_data.dart';
import '../models/room_model.dart';

class HotelProvider with ChangeNotifier {
  final List<Hotel> _hotels = mockHotels;
  final List<String> _favorites = [];
  Hotel? _selectedHotel;
  Room? _selectedRoom;

  List<Hotel> get hotels => _hotels;
  List<String> get favorites => _favorites;
  Hotel? get selectedHotel => _selectedHotel;
  Room? get selectedRoom => _selectedRoom;

  void toggleFavorite(String hotelId) {
    if (_favorites.contains(hotelId)) {
      _favorites.remove(hotelId);
    } else {
      _favorites.add(hotelId);
    }
    notifyListeners();
  }

  void selectHotel(String id) {
    _selectedHotel = _hotels.firstWhere((h) => h.id == id);
    notifyListeners();
  }

  void selectRoom(Room room) {
    _selectedRoom = room;
    notifyListeners();
  }

  void bookRoom(Room room) {
    // simple mock booking logic
    _selectedRoom = room;
    notifyListeners();
  }
}
