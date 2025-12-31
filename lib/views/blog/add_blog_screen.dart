import 'package:flutter/material.dart';

class AddBlogScreen extends StatelessWidget {
  const AddBlogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Blog")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: "Title")),
            const SizedBox(height: 16),
            TextField(decoration: const InputDecoration(labelText: "Subtitle")),
            const SizedBox(height: 16),
            TextField(
              maxLines: 6,
              decoration: const InputDecoration(labelText: "Content"),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: () {}, child: const Text("Publish Blog")),
          ],
        ),
      ),
    );
  }
}
