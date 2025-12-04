import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studentadminapp/screens/hotels/room_details_screen.dart';
import 'providers/hotel_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/hotels/hotel_details_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HotelProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => HomeScreen(),
        '/hotelDetails': (context) => HotelDetailsScreen(),
        '/roomDetails':(context) => RoomDetailsScreen(),
      },
    );
  }
}
