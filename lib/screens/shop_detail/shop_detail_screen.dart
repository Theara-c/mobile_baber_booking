import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/shop.dart';
import 'widgets/render_sub_tab.dart';

class ShopDetailScreen extends StatelessWidget {
  final Shop shop;
  final String? imagePath;

  const ShopDetailScreen({super.key, required this.shop, this.imagePath});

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
                    onPressed: () {
                      context.pop();
                    },
                    icon: const Icon(Icons.arrow_back, color: kText),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: imagePath != null
                    ? Image.asset(
                        imagePath!,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: double.infinity,
                        height: 200,
                        color: kSurface,
                        child: const Icon(
                          Icons.content_cut,
                          color: kAccent,
                          size: 50,
                        ),
                      ),
              ),

              const SizedBox(height: 24),

              RenderSubTab(
                shop: shop,
                onServiceSelect: (service) {
                  context.pushNamed(
                    'bookingServices',
                    extra: {'shop': shop, 'service': service},
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
