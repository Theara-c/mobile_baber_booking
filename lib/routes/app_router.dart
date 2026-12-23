
import 'package:barber_app/data/sample_booking.dart';
import 'package:barber_app/models/booking.dart';
import 'package:barber_app/models/menu_item.dart';
import 'package:barber_app/screens/book_appointment/book_appointment_screen.dart';
import 'package:barber_app/screens/booking_confirm/booking_confirm_screen.dart';
import 'package:barber_app/screens/booking_history/booking_history_screen.dart';
import 'package:barber_app/screens/booking_services/booking_services_screen.dart';
import 'package:barber_app/screens/profile/profile_screen.dart';
import 'package:go_router/go_router.dart';

import '../models/shop.dart';

import '../screens/home/home_screen.dart';
import '../screens/shop_detail/shop_detail_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // home screen
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) =>
          HomeScreen(initialIndex: state.extra as int? ?? 0),
    ),

    // shop detail
    GoRoute(
      path: '/shop-detail',
      name: 'shopDetail',
      builder: (context, state) {
        final shop = state.extra as Shop;
        return ShopDetailScreen(
          shop: shop,
          imagePath: AppImages.shopImage(shop.shopId),
        );
      },
    ),

    // // booking service
    GoRoute(
      path: '/booking-services',
      name: 'bookingServices',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;

        return BookingServicesScreen(
          shop: data['shop'] as Shop,
          menuItem: data['service'],
        );
      },
    ),

    // // book appointment
    GoRoute(
      path: '/book-appointment',
      name: 'bookAppointment',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;

        return BookAppointmentScreen(
          shop: data['shop'] as Shop,
          service: data['service'] as MenuItem,
          // bookingToEdit: data['booking'] as Booking?,
        );
      },
    ),

    // // booking comfirmationp
    GoRoute(
      path: '/booking-confirm',
      name: 'bookingConfirm',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;

        return BookingConfirmScreen(
          booking: data['booking'] as Booking,
          isUpdate: data['isUpdate'] as bool? ?? false,
        );
      },
    ),
    // // booking history
    GoRoute(
      path: '/booking-history',
      name: 'bookingHistory',
      builder: (context, state) => const BookingHistoryScreen(),
    ),
    // // profile
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
