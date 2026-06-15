import 'package:get_storage/get_storage.dart';
import '../models/favorite_item.dart';
import '../models/user_model.dart';

class StorageService {
  final GetStorage _box = GetStorage();
  static const _favoritesKey = 'favorites';
  static const _userKey = 'current_user';
  static const _themeKey = 'is_dark_mode';

  Future<void> saveUser(UserModel user) async {
    await _box.write(_userKey, user.toJson());
  }

  UserModel? getUser() {
    final data = _box.read<Map<String, dynamic>>(_userKey);
    if (data == null) return null;
    return UserModel.fromJson(data);
  }

  Future<void> clearUser() async {
    await _box.remove(_userKey);
  }

  bool isLoggedIn() => _box.hasData(_userKey);

  Future<void> toggleFavorite(FavoriteItem item) async {
    final favorites = getFavorites();
    final index = favorites.indexWhere((f) => f.id == item.id);
    if (index >= 0) {
      favorites[index] = favorites[index].copyWith(isFavorite: !favorites[index].isFavorite);
      if (!favorites[index].isFavorite) {
        favorites.removeAt(index);
      }
    } else {
      favorites.add(item.copyWith(isFavorite: true));
    }
    await _box.write(
        _favoritesKey, favorites.map((e) => e.toJson()).toList());
  }

  List<FavoriteItem> getFavorites() {
    final data = _box.read<List<dynamic>>(_favoritesKey);
    if (data == null) return [];
    return data
        .map((e) => FavoriteItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  bool isFavorite(int id) {
    return getFavorites().any((f) => f.id == id);
  }

  Future<void> clearFavorites() async {
    await _box.remove(_favoritesKey);
  }

  bool get isDarkMode => _box.read<bool>(_themeKey) ?? false;

  Future<void> setDarkMode(bool value) async {
    await _box.write(_themeKey, value);
  }
}
