import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class SosProfileScreen extends StatelessWidget {
  const SosProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirm Details"),
        backgroundColor: VsColors.emergencyRed,
        elevation: 0,
        foregroundColor: VsColors.surfaceWhite,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Review medical profile before sending alert.",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: VsDimens.sectionGap),
              
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 32,
                          backgroundColor: VsColors.goldContainer,
                          child: Text("G", style: TextStyle(fontSize: 24, color: VsColors.alertGold)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Ganesh Kadam", style: Theme.of(context).textTheme.headlineSmall),
                              Text("Age 67 • Male", style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: VsColors.emergencyRed.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text("B+", style: TextStyle(color: VsColors.emergencyRed, fontWeight: FontWeight.bold, fontSize: 20)),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    _buildDetailRow(context, "Conditions", "Diabetic"),
                    const SizedBox(height: 8),
                    _buildDetailRow(context, "Allergies", "Penicillin"),
                    const SizedBox(height: 8),
                    _buildDetailRow(context, "Medication", "Insulin"),
                  ],
                ),
              ),
              
              const SizedBox(height: VsDimens.sectionGap),
              
              VsCard(
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: VsColors.terracotta),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Last known location", style: Theme.of(context).textTheme.labelSmall?.copyWith(color: VsColors.inkVariant)),
                          Text("18.922, 73.123 (10 mins ago)", style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 48),
              
              VsEmergencyButton(
                label: "SEND SOS",
                onPressed: () {
                  Navigator.pushNamed(context, '/sos-active');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 100, child: Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: VsColors.inkVariant))),
        Expanded(child: Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
      ],
    );
  }
}
