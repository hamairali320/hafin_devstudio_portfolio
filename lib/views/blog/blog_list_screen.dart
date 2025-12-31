import 'package:flutter/material.dart';
import '../../models/blog_model.dart';
import '../../widgets/blog_card.dart';
import '../../widgets/section_heading.dart';
import 'blog_detail_screen.dart';

class BlogListScreen extends StatelessWidget {
  BlogListScreen({super.key});

  final List<BlogModel> blogs = [
    BlogModel(
      title: "Why Flutter is Best for Startups",
      subtitle: "Fast development, single codebase and beautiful UI",
      content:
          "Flutter allows startups to build fast, scalable and beautiful apps "
          "using a single codebase for mobile and web...",
      image: "assets/blog/flutter.png",
      date: "12 Jan 2025",
    ),
    BlogModel(
      title: "Responsive UI in Flutter",
      subtitle: "Mobile, Tablet and Desktop from one codebase",
      content:
          "Using LayoutBuilder, Flex and MediaQuery you can build apps "
          "that adapt perfectly to any screen size...",
      image: "assets/blog/responsive.png",
      date: "05 Feb 2025",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = 1;
            if (constraints.maxWidth >= 700) crossAxisCount = 2;
            if (constraints.maxWidth >= 1100) crossAxisCount = 3;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    "Blog",
                    "Articles & thoughts by HAFIN DevStudio",
                  ),

                  const SizedBox(height: 40),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: blogs.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (context, index) {
                      return BlogCard(
                        blog: blogs[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  BlogDetailScreen(blog: blogs[index]),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
