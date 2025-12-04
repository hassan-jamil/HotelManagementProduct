import '../models/hotel_model.dart';
import '../models/room_model.dart';

final mockHotels = <Hotel>[
  Hotel(
    id: 'h1',
    name: 'Joranny Hotels',
    address: 'Plot 204 Nesfik layout, Calabar, Cross River',
    image: 'asset/Rectangle 5.png',
    categories: [
      RoomCategory(
        id: 'c1',
        title: 'Standard rooms',
        totalRooms: 50,
        availableRooms: 20,
        price: 0.0,
        image: 'asset/Rectangle 16878.png',
        rooms: List.generate(5, (i) {
          return Room(
            id: 'r${i+1}',
            title: 'Room ${401 + i}',
            image: 'asset/Rectangle 16878.png',
            price: 15000 + i * 1000,
            available: i % 4 != 0,
          );
        }),
      ),
      RoomCategory(
        id: 'c2',
        title: 'Standard king rooms',
        totalRooms: 22,
        availableRooms: 5,
        price: 25000.0,
        image: 'asset/Rectangle 16878.png',
        rooms: List.generate(3, (i) => Room(
          id: 'rk${i+1}',
          title: 'King Room ${i+1}',
          image: 'asset/Rectangle 16878.png',
          price: 25000.0 + i*2000,
        )),
      ),
    ],
  ),
  // Add more hotels as needed...
];
