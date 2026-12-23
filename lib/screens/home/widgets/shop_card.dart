import 'package:baber_zin_app/models/shop.dart';
import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:baber_zin_app/theme/format_date.dart';
import 'package:flutter/material.dart';

class ShopCard extends StatelessWidget {
  final Shop shop;
  final String? imagePath;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const ShopCard({
    super.key,
    required this.shop,
    this.imagePath,
    required this.onTap,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    // final status = shopService.getShopStatus(shop);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(12),

        // Shop image
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: imagePath != null
              ? Image.asset(
                  imagePath!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: 100,
                  height: 100,
                  color: Colors.black26,
                  child: const Icon(
                    Icons.content_cut,
                    color: kAccent,
                    size: 35,
                  ),
                ),
        ),

        // Shop information
        title: Text(
          shop.name,
          style: const TextStyle(
            color: kText,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // Address
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    shop.address,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Opening hours
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: kSecondary),
                const SizedBox(width: 4),
                Text(
                  '${formatHour(shop.openHour)} - ${formatHour(shop.closeHour)}',
                  style: const TextStyle(color: kTextMuted, fontSize: 12),
                ),
              ],
            ),
          ],
        ),

        // Favorite button
        trailing: IconButton(
          onPressed: onFavoriteTap,
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.grey,
          ),
        ),
      ),
    );
  }
}
