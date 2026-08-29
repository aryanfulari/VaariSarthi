import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_demo_banner.dart';
import '../../widgets/vs_card.dart';

class SosActiveScreen extends StatelessWidget {
  const SosActiveScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VsColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            const VsDemoBanner(
              text: "Demo: alert generated locally. No live integration with police or ambulance services.",
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: VsColors.emergencyRed.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: VsColors.emergencyRed.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.campaign,
                          size: 80,
                          color: VsColors.emergencyRed,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      "Emergency alert generated",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: VsColors.emergencyRed,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Group leader and nearby volunteers have been notified.",
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 48),
                    VsCard(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(color: VsColors.terracotta),
                          const SizedBox(width: 24),
                          Text("Awaiting response...", style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(VsDimens.screenPadding),
              child: TextButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
                },
                child: const Text("Cancel Alert", style: TextStyle(color: VsColors.outline, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
