class Plants {
  final int id;
  final String name;
  final String imagePath;
  final String category;     // tên danh mục để khớp UI cũ
  final String description;
  final double price;
  final bool isFavorit;

  Plants({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.category,
    required this.description,
    required this.price,
    required this.isFavorit,
  });

  /// Parse từ JSON của API.
  /// Lưu ý: API trả `CategoryId` (số), nên truyền thêm `categoryName`
  /// đã map sẵn ở tầng service.
  factory Plants.fromJson(Map<String, dynamic> j, {required String categoryName}) {
    return Plants(
      id: j['Id'] as int,
      name: j['Name'] as String,
      imagePath: j['ImagePath'] as String,
      category: categoryName,
      description: (j['Description'] ?? '') as String,
      price: (j['Price'] as num).toDouble(),
      isFavorit: j['IsFavorit'] == true || j['IsFavorit'] == 1,
    );
  }
}
