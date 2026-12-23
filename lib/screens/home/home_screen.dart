import 'package:baber_zin_app/data/sample_booking.dart';
import 'package:baber_zin_app/models/shop.dart';
import 'package:baber_zin_app/screens/home/widgets/search_label.dart';
import 'package:baber_zin_app/services/app_service.dart';

import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets/bottom_nav_bar.dart';
import 'widgets/filter_row.dart';
import 'widgets/section_header.dart';
import 'widgets/shop_card.dart';

class HomeScreen extends StatefulWidget {
  final int initialIndex;

  const HomeScreen({super.key, this.initialIndex = 0});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchText = '';
  String selectedFilter = 'All';
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  List<String> favoriteShopIds = [];

  List<Shop> get displayedShops {
    return appServices.shopService.getAllShops().where((shop) {
      final matchesSearch = shop.name.toLowerCase().contains(
        searchText.toLowerCase(),
      );

      final matchesFilter =
          selectedFilter == 'All' ||
          appServices.shopService.isShopOpenNow(shop);

      final matchesFavorite =
          selectedIndex != 1 || favoriteShopIds.contains(shop.shopId);

      return matchesSearch && matchesFilter && matchesFavorite;
    }).toList();
  }

  void toggleFavorite(String shopId) {
    setState(() {
      if (favoriteShopIds.contains(shopId)) {
        favoriteShopIds.remove(shopId);
      } else {
        favoriteShopIds.add(shopId);
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final customer = customerService.getCustomerById(currentCustomerId);
    // final firstName = customer?.name.split(' ').first ?? 'Guest';
    final isFavoritePage = selectedIndex == 1;

    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Hello,',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        Text(
                          'Welcome, "firstName"',
                          style: const TextStyle(
                            color: kText,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    ClipOval(
                      child: Image.asset(
                        AppImages.profile,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 50,
                          height: 50,
                          color: const Color.fromARGB(255, 0, 0, 0),
                          child: const Icon(
                            Icons.person,
                            color: Color.fromARGB(255, 255, 255, 255),
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 13),
                    Text(
                      isFavoritePage
                          ? 'Your favorite shops'
                          : 'Find your barber shop',
                      style: const TextStyle(
                        color: kText,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isFavoritePage
                          ? 'Your saved barber shops are here.'
                          : 'Choose a shop and book your next haircut.',
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 20),
                    SearchLabel(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          searchText = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    FilterRow(
                      selectedFilter: selectedFilter,
                      onFilterChanged: (value) {
                        setState(() {
                          selectedFilter = value;
                        });
                      },
                    ),
                    const SizedBox(height: 28),
                    SectionHeader(
                      title: isFavoritePage ? 'Favorite Shops' : 'Barber Shops',
                    ),
                    const SizedBox(height: 16),
                    if (displayedShops.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            isFavoritePage
                                ? 'You have no favorite shops yet.'
                                : 'No barber shops found.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ),
                      )
                    else
                      ...displayedShops.map((shop) {
                        return ShopCard(
                          shop: shop,
                          imagePath: AppImages.shopImage(shop.shopId),
                          isFavorite: favoriteShopIds.contains(shop.shopId),
                          onFavoriteTap: () {
                            toggleFavorite(shop.shopId);
                          },
                          onTap: () {
                            context.pushNamed('shopDetail', extra: shop);
                          },
                        );
                      }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          if (index == 2) {
            context.goNamed('bookingHistory');
          } else if (index == 3) {
            context.goNamed('profile');
          } else {
            setState(() {
              selectedIndex = index;
            });
          }
        },
      ),
    );
  }
}
