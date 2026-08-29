import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_warning_banner.dart';
import '../../widgets/vs_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: VsDimens.navSafeBottom),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Banner
              Padding(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: VsColors.terracotta,
                      child: Icon(Icons.person, color: VsColors.surfaceWhite),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Ramdas More", style: Theme.of(context).textTheme.titleMedium),
                        Text("Group Leader", style: Theme.of(context).textTheme.labelSmall),
                      ],
                    ),
                  ],
                ),
              ),

              // Warning Banner (Simulated alert for demo)
              const VsWarningBanner(text: "Ganesh Kadam is outside the Dindi safety zone"),

              Padding(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Day/Leg Card with rust eyebrow
                    VsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("DAY 9 OF 21", style: Theme.of(context).textTheme.labelSmall?.copyWith(color: VsColors.rustLabel, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                          const SizedBox(height: 8),
                          Text("Walha to Lonand", style: Theme.of(context).textTheme.headlineMedium),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Icon(Icons.wb_sunny, color: VsColors.terracotta, size: 20),
                              const SizedBox(width: 8),
                              Text("32°C • Clear", style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: VsDimens.sectionGap),
                    
                    Text("Quick Actions", style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 16),
                    
                    // 2x2 Quick actions
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.5,
                      children: [
                        _buildActionCard(context, Icons.medical_services, "Medical Camps"),
                        _buildActionCard(context, Icons.water_drop, "Water Points"),
                        _buildActionCard(context, Icons.wc, "Toilets"),
                        _buildActionCard(context, Icons.local_police, "Police Posts"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, IconData icon, String title) {
    return VsCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: VsColors.terracotta, size: 32),
          const SizedBox(height: 8),
          Text(title, style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
