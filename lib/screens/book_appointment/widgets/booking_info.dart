import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/models/shop.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';



class BookingInfo extends StatelessWidget {
  final Shop shop;
  final MenuItem service;

  const BookingInfo({
    super.key,
    required this.shop,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Booking Information',
            style: TextStyle(color: kText, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(shop.name, style: const TextStyle(color: kText, fontSize: 16)),
          const SizedBox(height: 8),
          Text(service.name, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          Text(
            '${service.duration.inMinutes} minutes',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${service.price.toStringAsFixed(2)}',
            style: const TextStyle(color: kAccent, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
