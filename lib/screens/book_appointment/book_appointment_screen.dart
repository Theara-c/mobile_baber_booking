import 'package:baber_zin_app/models/booking.dart';
import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/models/shop.dart';
import 'package:flutter/material.dart';

class BookAppointmentScreen extends StatelessWidget {
  final Shop shop;
  final MenuItem menuItem;
  final Booking? bookingToEdit;

  const BookAppointmentScreen({
    super.key,
    required this.shop,
    required this.menuItem,
    this.bookingToEdit,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Ronan')));
  }
}
