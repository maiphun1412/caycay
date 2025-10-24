class BottomMenu {
  final int id;
  final String imagePath;

  BottomMenu(this.id, this.imagePath);

  // Parse từ JSON của API
  factory BottomMenu.fromJson(Map<String, dynamic> j) {
    return BottomMenu(
      j['Id'] as int,
      j['ImagePath'] as String,
    );
  }
}

// Dữ liệu tĩnh (fallback). Có thể giữ để demo offline.
List<BottomMenu> bottomMenu = [
  BottomMenu(0, 'assets/icons/home.png'),
  BottomMenu(1, 'assets/icons/heart.png'),
  BottomMenu(2, 'assets/icons/cart.png'),
  BottomMenu(3, 'assets/icons/settings.png'),
];
