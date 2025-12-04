import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/hotel_model.dart';
import '../../providers/hotel_provider.dart';

class HotelDetailsScreen extends StatelessWidget {
  const HotelDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Hotel hotel = ModalRoute.of(context)!.settings.arguments as Hotel;
    final hotelProv = Provider.of<HotelProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: BackButton(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.asset(hotel.image, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 12),
          Text(
            hotel.name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(hotel.address, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Room Categories',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              TextButton(onPressed: () {}, child: const Text('See all')),
            ],
          ),
          const SizedBox(height: 8),
          ...hotel.categories
              .map(
                (cat) => ListTile(
                  leading: Image.asset(cat.image, width: 70, fit: BoxFit.cover),
                  title: Text(cat.title),
                  subtitle: Text(
                    '${cat.availableRooms} rooms • ${cat.price.toStringAsFixed(0)}',
                  ),
                  trailing: ElevatedButton(
                    onPressed: () {
                      hotelProv.selectHotel(hotel.id);
                      Navigator.pushNamed(
                        context,
                        '/roomDetails',
                        arguments: {'hotel': hotel, 'category': cat},
                      );
                    },
                    child: const Text('View',style: TextStyle(color: Colors.white),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF071733),
                    ),
                  ),
                ),
              )
              .toList(),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              hotelProv.selectHotel(hotel.id);
              Navigator.pushNamed(
                context,
                '/roomDetails',
                arguments: {'hotel': hotel, 'category': hotel.categories.first},
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF071733),
              minimumSize: const Size.fromHeight(52),
            ),
            child: const Text('Book a Room',style: TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }
}
