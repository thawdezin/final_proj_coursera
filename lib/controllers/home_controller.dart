import 'package:get/get.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class HomeController extends GetxController {
  final posts = <PostModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxString('');

  final ApiService _api = ApiService();
  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await _api.fetchPosts();
      posts.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Failed to load data. Pull to refresh.';
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorite(int postId) => _storage.isFavorite(postId);

  void goToDetail(PostModel post) {
    Get.toNamed('/detail', arguments: post);
  }

  void goToFavorites() {
    Get.toNamed('/favorites');
  }

  void goToSettings() {
    Get.toNamed('/settings-menu');
  }
}
