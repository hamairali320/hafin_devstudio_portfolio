import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../widgets/section_heading.dart';

class ResumeScreen extends StatelessWidget {
  const ResumeScreen({super.key});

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
                "Resume",
                "Professional summary & experience",
              ),
              const SizedBox(height: 40),

              /// PROFILE SECTION
              isDesktop ? _desktopProfile(context) : _mobileProfile(context),

              const SizedBox(height: 60),

              /// EXPERIENCE & EDUCATION
              isDesktop
                  ? _desktopExperience(context)
                  : _mobileExperience(context),
            ],
          ),
        );
      },
    );
  }

  // ================= DESKTOP =================
  Widget _desktopProfile(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 80,
          backgroundImage: const AssetImage("assets/images/owner_img.png"),
        ),
        const SizedBox(width: 40),
        Expanded(child: _profileInfo(context)),
      ],
    );
  }

  // ================= MOBILE / TABLET =================
  Widget _mobileProfile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: CircleAvatar(
            radius: 80,
            backgroundImage: const AssetImage("assets/images/owner_img.png"),
          ),
        ),
        const SizedBox(height: 24),
        _profileInfo(context),
      ],
    );
  }

  Widget _profileInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "HAFIN DevStudio",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          "Flutter App Developer",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        Text(
          "I am a Flutter developer specializing in mobile & web "
          "applications with a focus on clean UI, performance "
          "and scalability. Helping startups and businesses "
          "bring ideas to life.",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () async {
            final Uri url = Uri.parse(
              'https://drive.google.com/file/d/1BzVKkBoNYgSg7Z1Pa_rdhPAE8116ypVc/view?usp=sharing',
            );

            if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
              throw 'Could not launch CV';
            }
          },
          icon: const Icon(Icons.download),
          label: const Text("Download CV"),
        ),
      ],
    );
  }

  // ================= DESKTOP EXPERIENCE =================
  Widget _desktopExperience(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _infoCard(
            context,
            title: "Experience",
            children: _experienceItems(context),
          ),
        ),
        const SizedBox(width: 40),
        Expanded(
          child: _infoCard(
            context,
            title: "Education",
            children: _educationItems(context),
          ),
        ),
      ],
    );
  }

  // ================= MOBILE / TABLET EXPERIENCE =================
  Widget _mobileExperience(BuildContext context) {
    return Column(
      children: [
        _infoCard(
          context,
          title: "Experience",
          children: _experienceItems(context),
        ),
        const SizedBox(height: 32),
        _infoCard(
          context,
          title: "Education",
          children: _educationItems(context),
        ),
      ],
    );
  }

  // ================= DATA =================
  List<Widget> _experienceItems(BuildContext context) => [
    _listItem(
      context,
      "Flutter Developer – Freelance",
      "2023 - Present",
      "Developing mobile and web apps using Flutter, "
          "Firebase and REST APIs.",
    ),
    _listItem(
      context,
      "Junior App Developer",
      "2022 - 2023",
      "Worked on UI development and bug fixing "
          "for Android applications.",
    ),
  ];

  List<Widget> _educationItems(BuildContext context) => [
    _listItem(
      context,
      "BS in Information Technology",
      "2021 - 2025",
      "Focused on software development, databases "
          "and mobile application development.",
    ),
  ];

  // ================= REUSABLE =================
  Widget _infoCard(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _listItem(
    BuildContext context,
    String title,
    String period,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(period, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Text(description, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
