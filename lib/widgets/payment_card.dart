import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../models/booking.dart';
import 'app_card.dart';

class PaymentCard extends StatelessWidget {
  final Booking booking;
  // True once the booking fee has been paid.
  final bool isPaid;

  const PaymentCard({
    super.key,
    required this.booking,
    this.isPaid = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Details',
            style: TextStyle(color: kText, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _paymentRow('Total Price', booking.totalFee),
          const SizedBox(height: 12),
          _paymentRow(
            isPaid
                ? 'Booking Fee (paid)'
                : 'Booking Fee (${(Booking.feeRate * 100).toStringAsFixed(0)}%)',
            booking.bookingFee,
            valueColor: kAccent,
          ),
          const Divider(color: Colors.grey, height: 24),
          _paymentRow('Remaining Amount', booking.remainingFee, isBold: true),
        ],
      ),
    );
  }

  Widget _paymentRow(
    String title,
    double amount, {
    Color valueColor = kText,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: valueColor,
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
