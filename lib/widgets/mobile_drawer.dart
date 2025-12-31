import 'package:flutter/material.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            ),
            child: Column(
              children: [
                /// LOGO IMAGE
                CircleAvatar(
                  radius: 30, // logo size
                  backgroundImage: AssetImage("assets/images/logo_hafin.png"),
                  backgroundColor: Colors.transparent,
                ),

                const SizedBox(width: 16),

                /// BRAND NAME
                Text(
                  "HAFIN DevStudio",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          _item(context, "Home", "/"),
          _item(context, "Services", "/services"),
          _item(context, "Skills", "/skills"),
          _item(context, "Projects", "/projects"),
          _item(context, "Blog", "/blog"),
          _item(context, "Resume", "/resume"),
          _item(context, "Contact / Hire Me", "/contact"),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, String title, String route) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }
}
