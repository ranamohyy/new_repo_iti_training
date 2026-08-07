import 'package:flutter/material.dart';
import 'package:iti_projects/models/article_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.model});
  final ArticleModel model;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                model.image ??
                    'https://storage.ghost.io/c/a5/00/a5004977-0dd2-4bcd-9292-dd0e05d4c59e/content/images/size/w1200/2025/06/download--2-.png',
              ),
            ),

            Text(model.author ?? ''),

            Text(model.disc ?? ''),
          ],
        ),
      ),
    );
  }
}
