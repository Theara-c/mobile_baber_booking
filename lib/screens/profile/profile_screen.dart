import 'package:baber_zin_app/data/sample_booking.dart';
import 'package:baber_zin_app/screens/home/widgets/bottom_nav_bar.dart';
import 'package:baber_zin_app/services/app_service.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedIndex = 3;

  @override
  Widget build(BuildContext context) {
    final customer = appServices.customerService.getCustomerById(currentCustomerId);
    return Scaffold(
      backgroundColor: kBackground,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'My Profile',
                  style: TextStyle(
                    color: kText,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (customer == null)
              const Text(
                'Customer info is not available.',
                style: TextStyle(color: Colors.grey),
              )
            else ...[
              Center(
                child: ClipOval(
                  child: Image.asset(
                    AppImages.profile,
                    width: 84,
                    height: 84,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  customer.name,
                  style: const TextStyle(
                    color: kText,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              _profileRow('Name', customer.name),
              _profileRow('Customer ID', customer.id),
            ],
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 3,
        onItemSelected: (index) {
          if (index == 0 || index == 1) {
            context.goNamed('home', extra: index);
          } else if (index == 2) {
            context.goNamed('bookingHistory');
          }
        },
      ),
    );
  }

  Widget _profileRow(String label, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(color: kText, fontSize: 16)),
        ],
      ),
    );
  }
}
