import 'package:barber_app/models/booking.dart';
import 'package:barber_app/services/app_service.dart';
import 'package:barber_app/theme/app_colors.dart';
import 'package:barber_app/widgets/payment_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets/booking_status_card.dart';
import 'widgets/qr_card.dart';

class BookingConfirmScreen extends StatefulWidget {
  final Booking booking;

  const BookingConfirmScreen({
    super.key,
    required this.booking,
  });

  @override
  State<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends State<BookingConfirmScreen> {
  late Booking booking;
  bool isLoading = false; 
  @override
  void initState() {
    super.initState();
    booking = widget.booking;
  }

  Future<void> confirmPayment() async {
    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final paid = appServices.bookingService.confirmPayment(
      customerId: currentCustomerId,
      bookingId: booking.id,
    );

    setState(() {
      isLoading = false;
      if (paid != null) booking = paid;
    });

    if (paid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not confirm payment.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: kBackground,
        body: Center(
          child: CircularProgressIndicator(color: kAccent),
        ),
      );
    }

    final isPending = booking.status == BookingStatus.pending;

    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => context.goNamed('home'),
                    icon: const Icon(Icons.arrow_back, color: kText),
                    tooltip: 'Back to Home',
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Booking Confirmation',
                    style: TextStyle(
                      color: kText,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              BookingStatusCard(
                status: booking.status,
              ),
              // user need to pay to completed the booking or left it pending
              if (isPending) const QrCard(),
              const SizedBox(height: 20),
              PaymentCard(booking: booking, isPaid: !isPending),
              const SizedBox(height: 24),
              if (isPending) ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: confirmPayment,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kAccent,
                      foregroundColor: kBackground,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('I Have Paid the Booking Fee'),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => context.goNamed('home'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kText,
                    side: const BorderSide(color: kAccent),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('Back to Home'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.goNamed('bookingHistory'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kSurface,
                    foregroundColor: kText,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('View My Bookings'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}