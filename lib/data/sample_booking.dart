// Central place for image asset paths.
// Keys match the IDs used in sample.dart (shopId / employee id).
class AppImages {
  static const String logo = 'assets/images/logo/logo.jpg';
  static const String paymentQr = 'assets/images/payment/qr.jpg';
  static const String profile = 'assets/images/profile/profile.jpg';
  static const String qrcode = "assets/images/payment/image.png";

  static const Map<String, String> shops = {
    'shop1': 'assets/images/shops/shop1.jpg',
    'shop2': 'assets/images/shops/shop2.jpg',
    'shop3': 'assets/images/shops/photo_2026-12-21_22-16-01.jpg',
  };

  static const Map<String, String> barbers = {
    'emp1': 'assets/images/barbers/photo_2026-12-21_22-18-20.jpg', // Dara
    'emp2': 'assets/images/barbers/photo_2026-12-21_22-18-59.jpg', // Sokha
    'emp3': 'assets/images/barbers/photo_2026-12-21_22-19-16.jpg', // Vicheka
    'emp4': 'assets/images/barbers/photo_2026-12-21_22-19-39.jpg', // Bora
    'emp5': 'assets/images/barbers/photo_2026-12-21_22-19-58.jpg', // Rith
    'emp6': 'assets/images/barbers/photo_2026-12-21_22-20-18.jpg', // Kosal
    'emp7': 'assets/images/barbers/photo_2026-12-21_22-20-38.jpg', // Vannak
  };

  static const Map<String, String> services = {
    'service1': 'assets/images/services/classic_haircut.jpg', // Basic Haircut
    'service2': 'assets/images/services/beard.jpg',           // Beard Trim
    'service3': 'assets/images/services/hair.jpg',            // Hair Styling
    'service4': 'assets/images/services/premium.jpg',         // Premium Haircut
    'service5': 'assets/images/services/beard.jpg',           // Beard Design
    'service6': 'assets/images/services/hair.jpg',            // Hair Coloring
    'service7': 'assets/images/services/classic_haircut.jpg', // Classic Haircut
    'service8': 'assets/images/services/beard.jpg',           // Beard Shaving
    'service9': 'assets/images/services/combo.jpg',           // Hair and Beard Combo
  };

  static String? shopImage(String shopId) => shops[shopId];
  static String? serviceImage(String serviceId) => services[serviceId];
  static String? barberImage(String employeeId) => barbers[employeeId];

}
