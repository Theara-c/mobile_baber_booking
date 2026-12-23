import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/models/shop.dart';

import '../../../theme/app_colors.dart';

import 'package:flutter/material.dart';

import 'shop_info.dart';
import 'shop_service_page.dart';
import 'shop_barber.dart';

class RenderSubTab extends StatefulWidget {
  final Shop shop;
  final Function(MenuItem) onServiceSelect;

  const RenderSubTab({
    super.key,
    required this.shop,
    required this.onServiceSelect,
  });

  @override
  State<RenderSubTab> createState() => _RenderSubTabState();
}

class _RenderSubTabState extends State<RenderSubTab> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = ['Shop Info', 'Services', 'Barbers'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = selectedTab == index;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTab = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: isSelected ? kAccent : Colors.grey.shade300,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Text(
                    tabs[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isSelected ? kAccent : Colors.grey,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 20),
        if (selectedTab == 0)
          ShopInfo(shop: widget.shop)
        else if (selectedTab == 1)
          ShopServicePage(
            services: widget.shop.menuItems,
            onSelect: widget.onServiceSelect,
          )
        else
          ShopBarber(employees: widget.shop.employees),
      ],
    );
  }
}
