import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'views/layout/main_layout.dart';

// SCREENS
import 'views/home/home_screen.dart';
import 'views/services/services_screen.dart';
import 'views/skills/skills_screen.dart';
import 'views/projects/projects_screen.dart';
import 'views/blog/blog_list_screen.dart';
import 'views/resume/resume_screen.dart';
import 'views/contact/contact_screen.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HAFIN DevStudio',
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: ThemeData.dark(useMaterial3: true),

      routes: {
        "/": (_) => MainLayout(child: HomeScreen()),
        "/services": (_) => MainLayout(child: ServicesScreen()),
        "/skills": (_) => MainLayout(child: SkillsScreen()),
        "/projects": (_) => MainLayout(child: ProjectsScreen()),
        "/blog": (_) => MainLayout(child: BlogListScreen()),
        "/resume": (_) => MainLayout(child: ResumeScreen()),
        "/contact": (_) => MainLayout(child: ContactScreen()),
      },
    );
  }
}
