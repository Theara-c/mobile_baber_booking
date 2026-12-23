import 'package:baber_zin_app/models/booking.dart';
import 'package:baber_zin_app/models/employee.dart';
import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/screens/book_appointment/widgets/barber_selection.dart';
import 'package:baber_zin_app/screens/book_appointment/widgets/booking_info.dart';
import 'package:baber_zin_app/screens/book_appointment/widgets/timetable_section.dart';
import 'package:baber_zin_app/services/app_service.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:baber_zin_app/widgets/payment_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/shop.dart';

class BookAppointmentScreen extends StatefulWidget {
  final Shop shop;
  final MenuItem service;

  const BookAppointmentScreen({
    super.key,
    required this.shop,
    required this.service,
  });

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  Employee? selectedEmployee;
  DateTime? selectedDate;
  TimeSlot? selectedTime;

  void selectEmployee(Employee employee) {
    setState(() {
      selectedEmployee = employee;
      selectedTime = null;
    });
  }

  void selectDate(DateTime date) {
    setState(() {
      selectedDate = date;
      selectedTime = null;
    });
  }

  void selectTime(TimeSlot time) {
    setState(() => selectedTime = time);
  }

  void continueBooking() {
    if (selectedEmployee == null ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a barber, date and time.')),
      );
      return;
    }
    print('shopId: ${widget.shop.shopId}');
    print('employeeServiceId: ${widget.service.id}');
    print('employeeId: ${selectedEmployee!.id}');
    print('bookingDate: ${selectedDate!}');
    print('timeSlot: ${selectedTime!}');

    final Booking? savedBooking = appServices.bookingService.createBooking(
      customerId: currentCustomerId,
      shopId: widget.shop.shopId,
      employeeServiceId: widget.service.id,
      employeeId: selectedEmployee!.id,
      bookingDate: selectedDate!,
      timeSlot: selectedTime!,
    );

    if (savedBooking == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'This time is not available. Please choose another time.',
          ),
        ),
      );
      return;
    }

    context.pushNamed(
      'bookingConfirm',
      extra: {'booking': savedBooking, 'isUpdate': false},
    );
  }

  Booking get previewBooking {
    final date = selectedDate ?? DateTime.now();
    final time = selectedTime ?? TimeSlot.nineAM;

    return appServices.bookingService.createBookingPreview(
      customerId: currentCustomerId,
      shopId: widget.shop.shopId,
      employeeServiceId: widget.service.id,
      bookingDate: date,
      timeSlot: time,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back, color: kText),
                  ),
                  const Icon(Icons.content_cut, color: kAccent),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Book Appointment',
                style: TextStyle(
                  color: kText,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              BookingInfo(shop: widget.shop, service: widget.service),
              const SizedBox(height: 24),
              BarberSelection(
                employees: widget.shop.employees,
                selectedEmployee: selectedEmployee,
                onSelect: selectEmployee,
              ),
              const SizedBox(height: 24),
              if (selectedEmployee != null)
                TimetableSection(
                  employee: selectedEmployee!,
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,
                  bookingService: appServices.bookingService,
                  shop: widget.shop,
                  employeeServiceId: widget.service.id,
                  excludeBookingId: null,
                  onDateSelect: selectDate,
                  onTimeSelect: selectTime,
                ),
              const SizedBox(height: 24),
              if (selectedEmployee != null &&
                  selectedDate != null &&
                  selectedTime != null)
                PaymentCard(booking: previewBooking),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: continueBooking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kAccent,
                    foregroundColor: kBackground,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Confirm Booking'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
