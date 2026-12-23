
import 'package:baber_zin_app/data/sample_booking.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../models/employee.dart';

class ShopBarber extends StatelessWidget {
  final List<Employee> employees;

  const ShopBarber({
    super.key,
    required this.employees,
  });

  @override
  Widget build(BuildContext context) {
    if (employees.isEmpty) {
      return const Center(
        child: Text(
          'No barbers available.',
          style: TextStyle(
            color: Colors.grey,
          ),
        ),
      );
    }

    return Column(
      children: employees.map((employee) {
        final barberImage = AppImages.barberImage(employee.id);
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: kSurface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: kSurface,
                backgroundImage:
                    barberImage != null ? AssetImage(barberImage) : null,
                child: barberImage == null
                    ? const Icon(
                        Icons.person,
                        color: kAccent,
                        size: 28,
                      )
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.name,
                      style: const TextStyle(
                        color: kText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      employee.specialization,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
