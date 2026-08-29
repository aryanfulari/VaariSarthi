import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_demo_banner.dart';
import '../../widgets/vs_card.dart';
import '../../widgets/vs_button.dart';

class IncomingSmsScreen extends StatelessWidget {
  const IncomingSmsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VsColors.emergencyRed,
      body: SafeArea(
        child: Column(
          children: [
            const VsDemoBanner(text: "Demo: Inbound SMS parsed locally by listener"),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.warning, size: 80, color: VsColors.surfaceWhite),
                    const SizedBox(height: 16),
                    Text(
                      "SOS RECEIVED",
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: VsColors.surfaceWhite,
                        fontSize: 40,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 32),
                    VsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Ganesh Kadam", style: Theme.of(context).textTheme.headlineMedium),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: VsColors.emergencyRed.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text("B+", style: TextStyle(color: VsColors.emergencyRed, fontWeight: FontWeight.bold, fontSize: 24)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text("Age 67 • Male • Group: 'Pune Yatri'", style: Theme.of(context).textTheme.bodyLarge),
                          const Divider(height: 32),
                          Text("Medical Profile", style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          _buildDetail(context, "Conditions:", "Diabetic"),
                          _buildDetail(context, "Medications:", "Insulin"),
                          const Divider(height: 32),
                          Row(
                            children: [
                              const Icon(Icons.location_on, color: VsColors.terracotta, size: 32),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Last known location", style: Theme.of(context).textTheme.labelSmall?.copyWith(color: VsColors.inkVariant, fontWeight: FontWeight.bold)),
                                    Text("18.922, 73.123 (10 mins ago)", style: Theme.of(context).textTheme.titleMedium),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(VsDimens.screenPadding),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: VsColors.surfaceWhite, width: 2),
                        foregroundColor: VsColors.surfaceWhite,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Dismiss", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: VsColors.surfaceWhite,
                        foregroundColor: VsColors.emergencyRed,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      ),
                      onPressed: () {
                        // Call logic
                      },
                      child: const Text("Call Member", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: VsColors.inkVariant))),
          Expanded(child: Text(value, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, color: VsColors.emergencyRed))),
        ],
      ),
    );
  }
}
