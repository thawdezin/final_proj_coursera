import 'package:get/get.dart';
import '../models/post_model.dart';
import '../models/favorite_item.dart';
import '../services/storage_service.dart';
import '../services/api_service.dart';

class DetailController extends GetxController {
  final post = Rx<PostModel?>(null);
  final isFavorite = false.obs;
  final isLoading = false.obs;

  final StorageService _storage = StorageService();
  final ApiService _api = ApiService();

  void loadPost(PostModel p) {
    post.value = p;
    isFavorite.value = _storage.isFavorite(p.id);
  }

  void loadFromFavorite(FavoriteItem item) {
    post.value = PostModel(id: item.id, title: item.title, body: item.description);
    isFavorite.value = true;
  }

  Future<void> fetchPost(int id) async {
    isLoading.value = true;
    try {
      final p = await _api.fetchPost(id);
      post.value = p;
      isFavorite.value = _storage.isFavorite(p.id);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load post details');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavorite() async {
    if (post.value == null) return;
    final item = FavoriteItem(
      id: post.value!.id,
      title: post.value!.title,
      description: post.value!.body,
    );
    await _storage.toggleFavorite(item);
    isFavorite.value = _storage.isFavorite(post.value!.id);
    Get.snackbar(
      isFavorite.value ? 'Added' : 'Removed',
      isFavorite.value
          ? 'Item added to favorites'
          : 'Item removed from favorites',
    );
  }
}
