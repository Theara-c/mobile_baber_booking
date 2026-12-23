
import 'package:barber_app/models/menu_item.dart';
import 'package:barber_app/models/shop.dart';
import 'package:barber_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookingServicesScreen extends StatelessWidget {
  final Shop shop;
  final MenuItem menuItem;
  const BookingServicesScreen({
    super.key,
    required this.shop,
    required this.menuItem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      context.pop();
                    },
                    icon: const Icon(Icons.arrow_back, color: kText),
                  ),
                ],
              ),
          
              const SizedBox(height: 24),
              Text(
                shop.name,
                style: const TextStyle(color: kText, fontSize: 22),
              ),
          
              const SizedBox(height: 8),
          
              const Text(
                'Service Selected',
                style: TextStyle(
                  color: kSecondary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
          
              const SizedBox(height: 24),
          
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: kSurface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      menuItem.name,
                      style: const TextStyle(
                        color: kText,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
          
                    const SizedBox(height: 12),
          
                    Text(
                      '${menuItem.duration.inMinutes} minutes',
                      style: const TextStyle(color: Colors.black, fontSize: 14),
                    ),
          
                    const SizedBox(height: 12),
          
                    Text(
                      '\$${menuItem.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
          
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.pushNamed(
                      'bookAppointment',
                      extra: {'shop': shop, 'service': menuItem},
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    side: BorderSide(),
                    backgroundColor: kBackground,
                    foregroundColor: kText,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
