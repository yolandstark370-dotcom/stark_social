import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),

              // Logo STARK SOCIAL
              Image.asset(
                "assets/images/logo/logo.png",
                width: 170,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.flash_on,
                  size: 100,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 30),

              // Titre
              Text(
                "Bienvenue sur\nSTARK SOCIAL",
                textAlign: TextAlign.center,
                style: AppTextStyles.headingLarge,
              ),

              const SizedBox(height: 12),

              // Description
              Text(
                "Connectez-vous, partagez vos moments et découvrez une nouvelle façon de communiquer.",
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium,
              ),

              const Spacer(),

              // Bouton Se Connecter (Redirection GoRouter)
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: () {
                    context.go('/login');
                  },
                  child: const Text("Se connecter"),
                ),
              ),

              const SizedBox(height: 15),

              // Bouton Créer un compte
              SizedBox(
                width: double.infinity,
                height: 58,
                child: OutlinedButton(
                  onPressed: () {
                    context.go('/register');
                  },
                  child: const Text("Créer un compte"),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}