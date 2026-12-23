import 'package:barber_app/models/booking.dart';
import 'package:barber_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BookingStatusCard extends StatelessWidget {
  final BookingStatus status;

  const BookingStatusCard({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isPending = status == BookingStatus.pending;

    final IconData icon = isPending ? Icons.hourglass_top : Icons.check_circle;
    final Color iconColor = isPending ? kAccent : Colors.green;
    final String title = isPending ? 'Awaiting Payment' : 'Booking Successful!';
    final String subtitle = isPending
        ? 'Pay the booking fee below to confirm your appointment.'
        : 'Your appointment has been confirmed.';

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 58),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: kText,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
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
