import 'package:flutter/material.dart';

class TopNavbar extends StatelessWidget {
  const TopNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Row(
        children: [
          /// LOGO / BRAND
          Text(
            "HAFIN DevStudio",
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),

          const Spacer(),

          _navItem(context, "Home", "/"),
          _navItem(context, "Services", "/services"),
          _navItem(context, "Skills", "/skills"),
          _navItem(context, "Projects", "/projects"),
          _navItem(context, "Blog", "/blog"),
          _navItem(context, "Resume", "/resume"),

          const SizedBox(width: 16),

          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, "/contact"),
            child: const Text("Hire Me"),
          ),
        ],
      ),
    );
  }

  Widget _navItem(BuildContext context, String title, String route) {
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
