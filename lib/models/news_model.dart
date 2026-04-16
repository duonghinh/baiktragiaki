class News {
  final int id;
  final String title;
  final String description; // Tóm tắt ngắn
  final String body;        // Nội dung chi tiết
  final String imageUrl;
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.body,
    required this.imageUrl,
    this.isFavorite = false,
  });

  // Chuyển đổi từ JSON của MockAPI sang đối tượng News trong Flutter
  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      // MockAPI thường trả về id dạng String, nên mình ép kiểu sang int
      id: int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      body: json['body'] ?? '',
      imageUrl: json['imageUrl'] ?? 'https://picsum.photos/800/600',
    );
  }
}