import 'package:flutter/material.dart';
import '../models/room_model.dart';

class RoomCard extends StatelessWidget {
  final Room room;
  final VoidCallback? onBook;
  const RoomCard({super.key, required this.room, this.onBook});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(room.image, width: 70, fit: BoxFit.cover),
      title: Text(room.title),
      subtitle: Text(room.available ? 'Open' : 'Booked'),
      trailing: ElevatedButton(
        onPressed: room.available ? onBook : null,
        child: const Text('Book'),
      ),
    );
  }
}
