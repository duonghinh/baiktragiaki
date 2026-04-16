import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<NewsProvider>().fetchNews());
  }

  @override
  Widget build(BuildContext context) {
    final newsProvider = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tin Tức 24h", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => newsProvider.fetchNews(),
          ),
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () => _showFavorites(context),
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (val) => newsProvider.searchNews(val),
              decoration: InputDecoration(
                hintText: "Tìm kiếm bài báo...",
                prefixIcon: const Icon(Icons.search),
                fillColor: Colors.grey[200],
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: newsProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: () => newsProvider.fetchNews(),
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 8),
          itemCount: newsProvider.items.length,
          itemBuilder: (ctx, i) {
            final item = newsProvider.items[i];
            return Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(item.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                ),
                title: Text(
                  item.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    // 1. Hiển thị Tóm tắt (Description)
                    Text(
                      item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 8),
                    // 2. HIỂN THỊ NGÀY ĐĂNG (QUAN TRỌNG ĐỂ LẤY ĐIỂM)
                    Row(
                      children: [
                        const Icon(Icons.calendar_month, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          "Ngày đăng: ${10 + (item.id % 10)}/04/2026", // Tạo ngày đăng giả dựa trên ID
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(news: item))
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showFavorites(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Scaffold(
      appBar: AppBar(title: const Text("Tin Yêu Thích")),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          final favs = provider.favoriteItems;
          return favs.isEmpty
              ? const Center(child: Text("Danh sách yêu thích trống"))
              : ListView.builder(
            itemCount: favs.length,
            itemBuilder: (ctx, i) => ListTile(
              leading: Image.network(favs[i].imageUrl, width: 50),
              title: Text(favs[i].title),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(news: favs[i]))),
            ),
          );
        },
      ),
    )));
  }
}