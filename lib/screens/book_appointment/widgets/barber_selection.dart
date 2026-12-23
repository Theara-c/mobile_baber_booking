
import 'package:baber_zin_app/data/sample_booking.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../models/employee.dart';

class BarberSelection extends StatelessWidget {
  final List<Employee> employees;
  final Employee? selectedEmployee;
  final Function(Employee) onSelect;

  const BarberSelection({
    super.key,
    required this.employees,
    required this.selectedEmployee,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose Your Barber',
          style: TextStyle(
            color: kText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),

        ...employees.map((employee) {
          final isSelected = selectedEmployee?.id == employee.id;
          final barberImage = AppImages.barberImage(employee.id);

          return GestureDetector(
            onTap: () => onSelect(employee),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? kAccent
                      : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: kSurface,
                    backgroundImage:
                        barberImage != null ? AssetImage(barberImage) : null,
                    child: barberImage == null
                        ? const Icon(
                            Icons.person,
                            color: kAccent,
                          )
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          employee.name,
                          style: const TextStyle(
                            color: kText,
                            fontWeight: FontWeight.bold,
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
                  if (isSelected)
                    const Icon(
                      Icons.check_circle,
                      color: kAccent,
                    ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
