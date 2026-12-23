import '../models/menu_item.dart';
import '../models/shop.dart';
class ShopService {
  final List<Shop> shops;
  ShopService({required this.shops});

  List<Shop> getAllShops() {
    return shops;
  }
  Shop? getShopById(String shopId) {
    for (final shop in shops) {
      if (shop.shopId == shopId) {
        return shop;
      }
    }
    return null;
  }
  MenuItem? getMenuItemById(String menuItemId) {
    for (final shop in shops) {
      for (final item in shop.menuItems) {
        if (item.id == menuItemId) {
          return item;
        }
      }
    }
    return null;
  }
  
bool isShopOpenAt(Shop shop, int hour) {
  return hour >= shop.openHour && hour < shop.closeHour;
}

bool isShopOpenNow(Shop shop, {DateTime? currentTime}) {
  final now = currentTime ?? DateTime.now();
  return isShopOpenAt(shop, now.hour);
}

bool getShopStatus(Shop shop, {DateTime? currentTime}) {
  return isShopOpenNow(shop, currentTime: currentTime);
}

}