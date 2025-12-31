import 'package:flutter/material.dart';
import 'package:hafin_devstudio_portfolio/views/contact/contact_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_texts.dart';

class HomeTablet extends StatelessWidget {
  const HomeTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Row(
            children: [
              // LEFT TEXT
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/images/logo_hafin.png', height: 140),
                    const SizedBox(height: 10),
                    Text(
                      AppTexts.name,
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppTexts.role,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppTexts.tagline,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, "/contact");
                          },
                          child: const Text("Hire Me"),
                        ),
                        const SizedBox(width: 16),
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

              // RIGHT IMAGE
              Expanded(
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      20,
                    ), // corners ko round kare
                    child: Image.asset(
                      "assets/images/owner_img.png",
                      width: 250,
                      height: 350,
                      fit: BoxFit.cover, // image ko properly fit kare
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
