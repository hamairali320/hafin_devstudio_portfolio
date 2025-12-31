import 'package:flutter/material.dart';
import '../../models/service_model.dart';
import '../../widgets/service_card.dart';
import '../../widgets/section_heading.dart';

class ServicesScreen extends StatelessWidget {
  ServicesScreen({super.key});

  final List<ServiceModel> services = [
    ServiceModel(
      title: "Mobile App Development",
      description:
          "High-quality Flutter apps for Android & iOS with clean UI and scalable architecture.",
      icon: Icons.phone_android,
    ),
    ServiceModel(
      title: "Flutter Web Apps",
      description:
          "Responsive and fast web applications built using Flutter Web.",
      icon: Icons.web,
    ),
    ServiceModel(
      title: "UI / UX Design",
      description:
          "Modern, user-friendly interfaces with dark/light theme support.",
      icon: Icons.design_services,
    ),
    ServiceModel(
      title: "Firebase Integration",
      description:
          "Authentication, Firestore, notifications and backend integration.",
      icon: Icons.cloud,
    ),
    ServiceModel(
      title: "App Maintenance",
      description:
          "Bug fixing, performance optimization and feature enhancements.",
      icon: Icons.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Responsive breakpoints
            int crossAxisCount = 1;
            if (constraints.maxWidth >= 600) crossAxisCount = 2;
            if (constraints.maxWidth >= 1100) crossAxisCount = 3;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// SECTION HEADING
                  const SectionHeading("Services", "What I can do for you"),

                  const SizedBox(height: 40),

                  /// SERVICES GRID
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: services.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                      childAspectRatio: 1.2,
                    ),
                    itemBuilder: (context, index) {
                      return ServiceCard(services[index]);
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
