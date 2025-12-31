import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_texts.dart';

class HomeMobile extends StatelessWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // PROFILE PIC
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "assets/images/owner_img.png",
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height / 2,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // NAME
              Text(
                AppTexts.name,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              // ROLE
              Text(
                AppTexts.role,
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 16),

              // TAGLINE
              Text(
                AppTexts.tagline,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 30),

              // BUTTONS
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/contact");
                    },
                    child: const Text("Hire Me"),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final Uri url = Uri.parse(
                        'https://drive.google.com/file/d/1BzVKkBoNYgSg7Z1Pa_rdhPAE8116ypVc/view?usp=sharing',
                      );

                      if (!await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      )) {
                        throw 'Could not launch CV';
                      }
                    },
                    icon: const Icon(Icons.download),
                    label: const Text("Download CV"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
