import 'package:flutter/material.dart';
import '../../models/project_model.dart';
import '../../widgets/project_card.dart';
import '../../widgets/section_heading.dart';

class ProjectsScreen extends StatelessWidget {
  ProjectsScreen({super.key});

  final List<ProjectModel> projects = [
    ProjectModel(
      title: "DairyVista – Management System",
      description:
          "A complete dairy management system including animals, employees, "
          "milk production, sales, expenses and profit analytics.",
      image: "assets/projects/dairyvista.png",
      technologies: ["Flutter", "Firebase", "Charts"],
    ),
    ProjectModel(
      title: "SmartEdu – Student Dashboard",
      description:
          "A responsive academic dashboard with attendance, assignments "
          "and event calendar.",
      image: "assets/projects/smartedu.png",
      technologies: ["Flutter", "Responsive UI"],
    ),
    ProjectModel(
      title: "Recipe Admin Panel",
      description:
          "Admin panel for managing recipes with authentication, search "
          "and masonry grid layout.",
      image: "assets/projects/recipe.png",
      technologies: ["Flutter", "Firebase", "Firestore"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = 1;

            if (constraints.maxWidth >= 700) {
              crossAxisCount = 2;
            }
            if (constraints.maxWidth >= 1100) {
              crossAxisCount = 3;
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// SECTION HEADING
                  const SectionHeading("Projects", "Some of my completed work"),

                  const SizedBox(height: 40),

                  /// PROJECT GRID
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: projects.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (context, index) {
                      return ProjectCard(projects[index]);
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
