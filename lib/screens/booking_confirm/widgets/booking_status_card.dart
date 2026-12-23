import 'package:baber_zin_app/models/booking.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';



// Shows "Awaiting Payment" until the fee is paid, then "Booking Successful".
class BookingStatusCard extends StatelessWidget {
  final BookingStatus status;
  final bool isUpdate;

  const BookingStatusCard({
    super.key,
    required this.status,
    this.isUpdate = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPending = status == BookingStatus.pending;

    final IconData icon = isPending ? Icons.hourglass_top : Icons.check_circle;
    final Color iconColor = isPending ? kAccent : kSecondary;
    final String title = isPending
        ? 'Awaiting Payment'
        : (isUpdate ? 'Booking Updated!' : 'Booking Successful!');
    final String subtitle = isPending
        ? 'Pay the booking fee below to confirm your appointment.'
        : (isUpdate
            ? 'Your appointment details have been updated.'
            : 'Your appointment has been confirmed.');

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 58),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(color: kText, fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
