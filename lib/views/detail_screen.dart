import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final News news;
  const DetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết"),
        actions: [
          Consumer<NewsProvider>(
            builder: (context, provider, child) => IconButton(
              icon: Icon(news.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
              onPressed: () => provider.toggleFavorite(news),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(news.imageUrl, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(news.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text("Cập nhật: 16/04/2026", style: TextStyle(color: Colors.grey)),
                  const Divider(height: 30),
                  Text(news.body, style: const TextStyle(fontSize: 18, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}