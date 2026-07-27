import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'login_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = "English";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              const Icon(
                Icons.agriculture,
                size: 80,
                color: AppColors.primary,
              ),

              const SizedBox(height: 20),

              const Text(
                "AI Farm OS",
                style: AppTextStyles.heading,
              ),

              const SizedBox(height: 10),

              const Text(
                "Choose Your Language",
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 40),

              languageTile("🇮🇳", "मराठी"),
              const SizedBox(height: 15),

              languageTile("🇮🇳", "हिन्दी"),
              const SizedBox(height: 15),

              languageTile("🇬🇧", "English"),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                        Navigator.push(
                             context,
                        MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
    ),
  );
},
                  child: const Text("Continue"),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget languageTile(String flag, String language) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedLanguage = language;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selectedLanguage == language
              ? AppColors.primary.withValues(alpha: 0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selectedLanguage == language
                ? AppColors.primary
                : AppColors.border,
          ),
        ),
        child: Row(
          children: [
            Text(
              flag,
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(width: 20),
            Text(
              language,
              style: AppTextStyles.title,
            ),
          ],
        ),
      ),
    );
  }
}