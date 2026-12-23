
import 'package:barber_app/models/booking.dart';
import 'package:barber_app/screens/home/widgets/bottom_nav_bar.dart';
import 'package:barber_app/services/app_service.dart';
import 'package:barber_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String formatTime(TimeSlot slot) {
    int hour = slot.hour;

    if (hour == 12) {
      return '12 PM';
    } else if (hour > 12) {
      return '${hour - 12} PM';
    } else {
      return '$hour AM';
    }
  }

  void cancelBooking(Booking booking) {
    bool cancelled =
        appServices.bookingService.cancelBooking(customerId: currentCustomerId,bookingId: booking.id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          cancelled ? 'Booking cancelled.' : 'Could not cancel booking.',
        ),
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bookings = appServices.bookingService
        .getBookingsByCustomer(currentCustomerId)
        .reversed
        .toList();

    return Scaffold(
      backgroundColor: kBackground,

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Bookings',
              style: TextStyle(
                color: kText,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: bookings.isEmpty
                  ? const Center(
                      child: Text(
                        'You have no bookings yet.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: bookings.length,
                      itemBuilder: (context, index) {
                        final booking = bookings[index];

                        final shop = appServices.shopService
                            .getShopById(booking.shopId);

                        final service = appServices.shopService
                            .getMenuItemById(booking.menuItemId);

                        final employee = booking.employeeId == null
                            ? null
                            : appServices.employeeService
                                .getEmployeeById(booking.employeeId!);

                        Color statusColor = Colors.blueAccent;

                        if (booking.status == BookingStatus.confirmed) {
                          statusColor = const Color(0xFFA8B5A0);
                        } else if (booking.status == BookingStatus.cancelled) {
                          statusColor = Colors.redAccent;
                        }

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: kSurface,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      shop?.name ?? 'Barber Shop',
                                      style: const TextStyle(
                                        color: kText,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  Text(
                                    booking.status.name.toUpperCase(),
                                    style: TextStyle(
                                      color: statusColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              _detailRow(
                                'Service',
                                service?.name ?? 'Service',
                              ),

                              _detailRow(
                                'Barber',
                                employee?.name ?? 'Not selected',
                              ),

                              _detailRow(
                                'Date',
                                formatDate(booking.bookingDate),
                              ),

                              _detailRow(
                                'Time',
                                formatTime(booking.timeSlot),
                              ),

                              const Divider(height: 22),

                              _detailRow(
                                'Total',
                                '\$${booking.totalFee.toStringAsFixed(2)}',
                                isBold: true,
                              ),

                              if (booking.status == BookingStatus.confirmed)
                                OutlinedButton(
                                  onPressed: () => cancelBooking(booking),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.redAccent,
                                  ),
                                  child: const Text('Cancel Booking'),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavBar(
        selectedIndex: 2,
        onItemSelected: (index) {
          if (index == 0 || index == 1) {
            context.goNamed('home', extra: index);
          } else if (index == 3) {
            context.goNamed('profile');
          }
        },
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.grey),
          ),

          
             Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: kText,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          
        ],
      ),
    );
  }
}