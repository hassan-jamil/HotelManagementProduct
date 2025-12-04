import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/hotel_model.dart';
import '../../models/room_model.dart';
import '../../providers/hotel_provider.dart';

class RoomDetailsScreen extends StatelessWidget {
  const RoomDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final Hotel hotel = args['hotel'] as Hotel;
    final RoomCategory category = args['category'] as RoomCategory;
    final hotelProv = Provider.of<HotelProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, leading: BackButton(color: Colors.black)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Image.asset(category.image, height: 220, fit: BoxFit.cover),
        const SizedBox(height: 12),
        Text(category.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text('${category.totalRooms} rooms. ${category.availableRooms} available rooms', style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 12),
        const Text('Features', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        ExpansionTile(title: const Text('Basic'), children: const [
          ListTile(title: Text('Air conditioner')),
          ListTile(title: Text('Flat screen TV')),
          ListTile(title: Text('Wifi connection')),
        ]),
        ExpansionTile(title: const Text('Bedroom details'), children: const [
          ListTile(title: Text('Queen bed')),
          ListTile(title: Text('Wardrobe')),
        ]),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/booking', arguments: {'hotel': hotel, 'category': category}),
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF071733), minimumSize: const Size.fromHeight(52)),
          child: const Text('Book a Room'),
        ),
        const SizedBox(height: 16),
        const Text('Available rooms', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        ...category.rooms.map((r) => ListTile(
          leading: Image.asset(r.image, width: 70, fit: BoxFit.cover),
          title: Text(r.title),
          subtitle: Text(r.available ? 'Open' : 'Booked'),
          trailing: OutlinedButton(
            onPressed: r.available ? () {
              hotelProv.selectRoom(r);
              Navigator.pushNamed(context, '/booking', arguments: {'hotel': hotel, 'category': category, 'room': r});
            } : null,
            child: const Text('Book'),
          ),
        )).toList(),
      ]),
    );
  }
}
