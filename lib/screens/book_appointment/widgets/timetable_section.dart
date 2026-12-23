import 'package:baber_zin_app/models/booking.dart';
import 'package:baber_zin_app/models/employee.dart';
import 'package:baber_zin_app/models/shop.dart';
import 'package:baber_zin_app/services/booking_service.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:baber_zin_app/theme/format_date.dart';
import 'package:flutter/material.dart';



class TimetableSection extends StatelessWidget {
  final Employee employee;
  final Shop shop;
  final DateTime? selectedDate;
  final TimeSlot? selectedTime;
  final BookingService bookingService;
  final String employeeServiceId;
  final String? excludeBookingId;
  final Function(DateTime) onDateSelect;
  final Function(TimeSlot) onTimeSelect;

  const TimetableSection({
    super.key,
    required this.employee,
    required this.shop,
    required this.selectedDate,
    required this.selectedTime,
    required this.bookingService,
    required this.employeeServiceId,
    this.excludeBookingId,
    required this.onDateSelect,
    required this.onTimeSelect,
  });

  @override
  Widget build(BuildContext context) {
    final availableTimes = selectedDate == null
        ? <TimeSlot>[]
        : bookingService.getAvailableTimeSlots(
            shopId: shop.shopId,
            employeeId: employee.id,
            employeeServiceId: employeeServiceId,
            bookingDate: selectedDate!,
            excludeBookingId: excludeBookingId,
          );

    // Only show the hours this shop is open.
    final shopSlots = TimeSlot.values
        .where((slot) => slot.hour >= shop.openHour && slot.hour < shop.closeHour)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose Date',
          style: TextStyle(color: kText, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () async {
              final today = DateTime.now();
              final todayOnly = DateTime(today.year, today.month, today.day);
              final initial = selectedDate != null && !selectedDate!.isBefore(todayOnly)
                  ? selectedDate!
                  : todayOnly;
              final date = await showDatePicker(
                context: context,
                initialDate: initial,
                firstDate: todayOnly,
                lastDate: today.add(const Duration(days: 30)),
              );
              if (date != null) onDateSelect(date);
            },
            icon: const Icon(Icons.calendar_month),
            label: Text(selectedDate == null
                ? 'Select a date'
                : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Choose Time',
          style: TextStyle(color: kText, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (selectedDate == null)
          const Text('Please select a date first.', style: TextStyle(color: Colors.grey))
        else if (shopSlots.isEmpty)
          const Text('This shop has no opening hours set.', style: TextStyle(color: Colors.grey))
        else ...[
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: shopSlots.map((slot) {
              final isSelected = selectedTime == slot;
              final isAvailable = availableTimes.contains(slot);

              return ChoiceChip(
                label: Text(formatHour(slot.hour)),
                selected: isSelected,
                onSelected: isAvailable ? (_) => onTimeSelect(slot) : null,
                selectedColor: kAccent,
                backgroundColor: kSurface,
                disabledColor: const Color(0xFFE0E0E0),
                labelStyle: TextStyle(
                  color: isSelected
                      ? kBackground
                      : isAvailable
                          ? kText
                          : Colors.grey,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          const Text(
            'Greyed-out times are already booked or unavailable.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ],
    );
  }
}
