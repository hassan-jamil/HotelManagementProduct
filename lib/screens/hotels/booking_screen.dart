import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/hotel_model.dart';
import '../../models/room_model.dart';
import '../../providers/hotel_provider.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTimeRange? _range;
  final _nameCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map? ?? {};
    final Hotel? hotel = args['hotel'] as Hotel?;
    final RoomCategory? category = args['category'] as RoomCategory?;
    final Room? room = args['room'] as Room?;
    final hotelProv = Provider.of<HotelProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (hotel != null)
            Text(
              hotel.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          if (category != null) Text(category.title),
          const SizedBox(height: 12),
          ListTile(
            title: const Text('Select dates'),
            subtitle: Text(
              _range == null
                  ? 'Pick check-in & check-out'
                  : '${_range!.start.toLocal().toShortDateString()} - ${_range!.end.toLocal().toShortDateString()}',
            ),
            trailing: ElevatedButton(
              onPressed: () async {
                final now = DateTime.now();
                final result = await showDateRangePicker(
                  context: context,
                  firstDate: now,
                  lastDate: now.add(const Duration(days: 365)),
                );
                if (result != null) setState(() => _range = result);
              },
              child: const Text('Pick'),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(
              labelText: 'Guest name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // perform booking action
              if (room != null) {
                hotelProv.bookRoom(room);
              }
              // show simple success
              showDialog(
                context: context,
                builder:
                    (c) => AlertDialog(
                      title: const Text('Booked'),
                      content: const Text('Your booking is confirmed (mock).'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(c);
                            Navigator.popUntil(
                              context,
                              ModalRoute.withName('/home'),
                            );
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF071733),
            ),
            child: const Text('Confirm Booking'),
          ),
        ],
      ),
    );
  }
}

extension DateHelper on DateTime {
  String toShortDateString() => '${this.day}/${this.month}/${this.year}';
}
