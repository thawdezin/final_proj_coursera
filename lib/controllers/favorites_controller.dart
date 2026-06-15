import 'package:get/get.dart';
import '../models/favorite_item.dart';
import '../services/storage_service.dart';

class FavoritesController extends GetxController {
  final favorites = <FavoriteItem>[].obs;
  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    favorites.assignAll(_storage.getFavorites());
  }

  void toggleFavorite(FavoriteItem item) async {
    await _storage.toggleFavorite(item);
    loadFavorites();
  }

  void clearAll() async {
    await _storage.clearFavorites();
    favorites.clear();
    Get.snackbar('Cleared', 'All favorites removed');
  }

  void goToDetail(FavoriteItem item) {
    if (item.id > 0) {
      Get.toNamed('/detail', arguments: item);
    }
  }
}
