import 'package:flutter/material.dart';
import '../../widgets/section_heading.dart';
import '../../widgets/contact_info_tile.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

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
                "Contact",
                "Let's build something great together",
              ),
              const SizedBox(height: 40),

              isDesktop ? _desktopLayout(context) : _mobileLayout(context),
            ],
          ),
        );
      },
    );
  }

  // ================= DESKTOP =================
  Widget _desktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _leftInfo(context)),
        const SizedBox(width: 60),
        Expanded(child: _contactForm(context)),
      ],
    );
  }

  // ================= MOBILE / TABLET =================
  Widget _mobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _leftInfo(context),
        const SizedBox(height: 40),
        _contactForm(context),
      ],
    );
  }

  // ================= LEFT INFO =================
  Widget _leftInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hire HAFIN DevStudio",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Text(
          "Looking for a Flutter developer to build modern, "
          "responsive and scalable apps? I’m available for "
          "freelance projects, long-term work and collaborations.",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 32),
        const ContactInfoTile(
          icon: Icons.email,
          title: "Email",
          value: "hafindevstudio@gmail.com",
        ),
        const ContactInfoTile(
          icon: Icons.phone,
          title: "Phone",
          value: "+92 300 1234567",
        ),
        const ContactInfoTile(
          icon: Icons.location_on,
          title: "Location",
          value: "Pakistan (Remote Worldwide)",
        ),
      ],
    );
  }

  // ================= FORM =================
  Widget _contactForm(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Send a Message",
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _input("Your Name"),
            const SizedBox(height: 16),
            _input("Email Address"),
            const SizedBox(height: 16),
            _input("Project Details", maxLines: 5),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Hire Me"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
