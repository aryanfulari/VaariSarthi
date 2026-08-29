import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class DindiIdScreen extends StatelessWidget {
  final String dindiId = "4827"; // Hardcoded for demo per workplan

  const DindiIdScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Dindi ID"),
        backgroundColor: VsColors.cream,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              VsCard(
                child: Column(
                  children: [
                    const Icon(Icons.check_circle, size: 64, color: VsColors.forestGreen),
                    const SizedBox(height: 16),
                    Text("Dindi Created!", style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text(
                      "Share this code with your members so they can join.",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: dindiId));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("ID copied to clipboard")),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                        decoration: BoxDecoration(
                          color: VsColors.greenContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              dindiId,
                              style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 8,
                                color: VsColors.forestGreen,
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.copy, color: VsColors.forestGreen),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              VsPrimaryButton(
                label: "Go to Home",
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
