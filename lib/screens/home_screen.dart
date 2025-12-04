import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/hotel_provider.dart';
import '../widgets/hotel_card.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final hotelProv = Provider.of<HotelProvider>(context);
    final hotels = hotelProv.hotels;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Top Hotels',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: hotels.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder:
                  (_, i) => GestureDetector(
                    onTap: () {
                      hotelProv.selectHotel(hotels[i].id);
                      Navigator.pushNamed(
                        context,
                        '/hotelDetails',
                        arguments: hotels[i],
                      );
                    },
                    child: HotelCard(hotel: hotels[i]),
                  ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Hotels Nearby',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              TextButton(onPressed: () {}, child: const Text('See all')),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: hotels.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 3 / 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemBuilder:
                (_, idx) => GestureDetector(
                  onTap: () {
                    hotelProv.selectHotel(hotels[idx].id);
                    Navigator.pushNamed(
                      context,
                      '/hotelDetails',
                      arguments: hotels[idx],
                    );
                  },
                  child: HotelCard(hotel: hotels[idx]),
                ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
