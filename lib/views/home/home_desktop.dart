import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_texts.dart';

class HomeDesktop extends StatelessWidget {
  const HomeDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
          child: Row(
            children: [
              // LEFT CONTENT
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/images/logo_hafin.png', height: 160),
                    const SizedBox(height: 30),
                    Text(
                      AppTexts.name,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      AppTexts.role,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 500,
                      child: Text(
                        AppTexts.tagline,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, "/contact");
                          },
                          child: const Text("Hire Me"),
                        ),
                        const SizedBox(width: 20),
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
                flex: 2,
                child: Center(
                  child: ClipRRect(
                    clipBehavior: Clip.antiAlias,
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/owner_img.png',
                      fit: BoxFit.cover,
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
