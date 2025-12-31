import '../../core/responsive/responsive_layout.dart';
import 'package:flutter/material.dart';
import 'home_mobile.dart';
import 'home_tablet.dart';
import 'home_desktop.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: HomeMobile(),
      tablet: HomeTablet(),
      desktop: HomeDesktop(),
    );
  }
}
