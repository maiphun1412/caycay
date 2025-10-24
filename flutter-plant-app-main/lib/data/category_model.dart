class Category {
  final int id;
  final String name;

  Category(this.id, this.name);

  // Parse từ JSON của API
  factory Category.fromJson(Map<String, dynamic> j) {
    return Category(
      j['Id'] as int,
      j['Name'] as String,
    );
  }
}

// Dữ liệu tĩnh (fallback). Có thể bỏ khi dùng API hoàn toàn.
List<Category> categories = [
  Category(0, 'All'),
  Category(1, 'Outdoor'),
  Category(2, 'Indoor'),
  Category(3, 'Office'),
  Category(4, 'Garden'),
];
