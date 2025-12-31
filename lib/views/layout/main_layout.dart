import 'package:flutter/material.dart';
import '../../widgets/top_navbar.dart';
import '../../widgets/mobile_drawer.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MobileDrawer(),
      appBar: MediaQuery.of(context).size.width < 900
          ? AppBar(title: const Text("HAFIN DevStudio"))
          : null,
      body: Column(
        children: [
          if (MediaQuery.of(context).size.width >= 900) const TopNavbar(),
          Expanded(child: child),
        ],
      ),
    );
  }
}
