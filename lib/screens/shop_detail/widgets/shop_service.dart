
import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/services/employee_service.dart';
import 'package:baber_zin_app/widgets/service_card.dart';
import 'package:flutter/material.dart';


class ShopService extends StatelessWidget {
  final List<MenuItem> services;
  final Function(MenuItem) onSelect;

  const ShopService({
    super.key,
    required this.services,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) {
      return const Center(
        child: Text(
          'No services available.',
          style: TextStyle(
            color: Colors.grey,
          ),
        ),
      );
    }

    return Column(
      children: services.map((service) {
        return ServiceCard(
          serviceItem: service,
          onSelect: onSelect,
        );
      }).toList(),
    );
  }
}
