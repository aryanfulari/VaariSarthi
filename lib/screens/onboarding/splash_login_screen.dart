import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class SplashLoginScreen extends StatelessWidget {
  const SplashLoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Logo placeholder
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: VsColors.terracotta,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.group, size: 60, color: VsColors.surfaceWhite),
              ),
              const SizedBox(height: 32),
              Text(
                "VaariSarthi",
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: VsColors.terracotta,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "A Safety Companion for Your Holy Journey",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: VsColors.inkVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              VsCard(
                child: Column(
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Full Name",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () {
                        // Image picker logic
                      },
                      icon: const Icon(Icons.add_a_photo),
                      label: const Text("Add Photo (Optional)"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              VsPrimaryButton(
                label: "Continue",
                onPressed: () {
                  Navigator.pushNamed(context, '/medical');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
