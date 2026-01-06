// lib/widgets/post_card.dart
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../screens/post_detail_page.dart';

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({Key? key, required this.post}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(post.name, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(post.company),
            SizedBox(height: 8),
            Text(post.description, maxLines: 2, overflow: TextOverflow.ellipsis),
            SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PostDetailPage(post: post),
                    ),
                  );
                },
                child: Text("View Experience"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
