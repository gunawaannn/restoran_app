class RestaurantSummary {
  final String id;
  final String name;
  final String city;
  final double rating;
  final String pictureId;

  RestaurantSummary({
    required this.id,
    required this.name,
    required this.city,
    required this.rating,
    required this.pictureId,
  });

  factory RestaurantSummary.fromJson(Map<String, dynamic> json) {
    return RestaurantSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      rating: (json['rating'] as num).toDouble(),
      pictureId: json['pictureId'] as String,
    );
  }
}

class Category {
  final String name;
  Category({required this.name});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(name: json['name'] as String);
  }
}

class MenuItem {
  final String name;
  MenuItem({required this.name});

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(name: json['name'] as String);
  }
}

class RestaurantDetail {
  final String id;
  final String name;
  final String city;
  final String address;
  final String description;
  final double rating;
  final String pictureId;
  final List<Category> categories;
  final List<MenuItem> foods;
  final List<MenuItem> drinks;

  RestaurantDetail({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.description,
    required this.rating,
    required this.pictureId,
    required this.categories,
    required this.foods,
    required this.drinks,
  });

  factory RestaurantDetail.fromJson(Map<String, dynamic> json) {
    return RestaurantDetail(
      id: json['id'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      address: json['address'] as String,
      description: json['description'] as String,
      rating: (json['rating'] as num).toDouble(),
      pictureId: json['pictureId'] as String,
      categories: (json['categories'] as List)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
      foods: (json['menus']['foods'] as List)
          .map((e) => MenuItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      drinks: (json['menus']['drinks'] as List)
          .map((e) => MenuItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
