class FavoriteItem {
  final int id;
  final String title;
  final String description;
  final bool isFavorite;

  FavoriteItem({
    required this.id,
    required this.title,
    required this.description,
    this.isFavorite = false,
  });

  FavoriteItem copyWith({
    int? id,
    String? title,
    String? description,
    bool? isFavorite,
  }) =>
      FavoriteItem(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'isFavorite': isFavorite,
      };

  factory FavoriteItem.fromJson(Map<String, dynamic> json) => FavoriteItem(
        id: json['id'] ?? 0,
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        isFavorite: json['isFavorite'] ?? false,
      );
}
