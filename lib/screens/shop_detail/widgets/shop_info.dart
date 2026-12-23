import 'package:baber_zin_app/models/shop.dart';
import 'package:baber_zin_app/services/app_service.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:baber_zin_app/theme/format_date.dart';
import 'package:baber_zin_app/widgets/info_row.dart';
import 'package:flutter/material.dart';


class ShopInfo extends StatelessWidget {
  final Shop shop;

  const ShopInfo({
    super.key,
    required this.shop,
  });

  String _priceRange() {
    if (shop.menuItems.isEmpty) return 'No services yet';

    final prices = shop.menuItems.map((service) => service.price).toList();
    final low = prices.reduce((a, b) => a < b ? a : b);
    final high = prices.reduce((a, b) => a > b ? a : b);

    if (low == high) return '\$${low.toStringAsFixed(2)}';
    return '\$${low.toStringAsFixed(2)} - \$${high.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final barbers = shop.employees
        .map((employee) => '${employee.name} (${employee.specialization})')
        .join(', ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          shop.name,
          style: const TextStyle(
            color: kText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        InfoRow(
          icon: Icons.location_on_outlined,
          iconColor: kAccent,
          text: shop.address,
        ),
        const SizedBox(height: 12),
        InfoRow(
          icon: Icons.access_time,
          iconColor: kSecondary,
          text: 'Hours: ${formatHour(shop.openHour)} - ${formatHour(shop.closeHour)}',
        ),
        const SizedBox(height: 12),
        InfoRow(
          icon: Icons.content_cut,
          iconColor: kAccent,
          text: '${shop.menuItems.length} services · ${_priceRange()}',
        ),
        const SizedBox(height: 12),
        InfoRow(
          icon: Icons.people_outline,
          iconColor: kSecondary,
          text: shop.employees.isEmpty
              ? 'No barbers yet'
              : '${shop.employees.length} barbers: $barbers',
        ),
      ],
    );
  }
}
