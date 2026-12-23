
import 'package:baber_zin_app/data/sample_booking.dart';
import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';


class ServiceCard extends StatelessWidget {
  final MenuItem serviceItem;
  final Function(MenuItem) onSelect;

  const ServiceCard({
    super.key,
    required this.serviceItem,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final serviceImage = AppImages.serviceImage(serviceItem.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: serviceImage != null
                ? Image.asset(
                    serviceImage,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 64,
                    height: 64,
                    color: Colors.black26,
                    child: const Icon(
                      Icons.content_cut,
                      color: kAccent,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serviceItem.name,
                  style: const TextStyle(
                    color: kText,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${serviceItem.duration.inMinutes} minutes',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${serviceItem.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: kAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => onSelect(serviceItem),
            style: ElevatedButton.styleFrom(
              backgroundColor: kAccent,
              foregroundColor: kBackground,
            ),
            child: const Text('Select'),
          ),
        ],
      ),
    );
  }
}
