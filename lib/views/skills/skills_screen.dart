import 'package:flutter/material.dart';

import '../../models/skill_model.dart';
import '../../widgets/section_heading.dart';
import '../../widgets/skill_chip.dart';

class SkillsScreen extends StatelessWidget {
  SkillsScreen({super.key});

  final List<SkillModel> coreSkills = [
    SkillModel("Flutter"),
    SkillModel("Dart"),
    SkillModel("Firebase"),
    SkillModel("REST APIs"),
    SkillModel("State Management"),
    SkillModel("Responsive UI"),
    SkillModel("Clean Architecture"),
  ];

  final List<SkillModel> tools = [
    SkillModel("Android Studio"),
    SkillModel("VS Code"),
    SkillModel("Git & GitHub"),
    SkillModel("Firebase Console"),
    SkillModel("Postman"),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth >= 1000;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                "Skills",
                "Technologies & tools I work with",
              ),
              const SizedBox(height: 40),

              isDesktop
                  ? _desktopLayout(context)
                  : _mobileTabletLayout(context),
            ],
          ),
        );
      },
    );
  }

  /// ===================== DESKTOP =====================
  Widget _desktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _skillsContent(context)),
        const SizedBox(width: 60),
        Expanded(flex: 1, child: _summary(context)),
      ],
    );
  }

  /// ===================== MOBILE / TABLET =====================
  Widget _mobileTabletLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _skillsContent(context),
        const SizedBox(height: 40),
        _summary(context),
      ],
    );
  }

  /// ===================== SKILLS =====================
  Widget _skillsContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _title(context, "Core Skills"),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: coreSkills.map((e) => SkillChip(e.name)).toList(),
        ),
        const SizedBox(height: 32),
        _title(context, "Tools & Platforms"),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: tools.map((e) => SkillChip(e.name)).toList(),
        ),
      ],
    );
  }

  /// ===================== SUMMARY =====================
  Widget _summary(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title(context, "Professional Summary"),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              "I am a Flutter developer at HAFIN DevStudio, "
              "specialized in building modern, responsive "
              "and scalable mobile & web applications.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _title(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
