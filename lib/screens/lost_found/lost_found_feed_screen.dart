import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_rail_card.dart';
import '../../widgets/vs_button.dart';

class LostFoundFeedScreen extends StatelessWidget {
  const LostFoundFeedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lost & Found"),
        backgroundColor: VsColors.cream,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(VsDimens.screenPadding).copyWith(bottom: VsDimens.navSafeBottom),
          children: [
            Text("Public Feed", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text("Showing 'Lost' reports only. Found reports are matched automatically.", style: Theme.of(context).textTheme.labelSmall),
            const SizedBox(height: 24),
            
            // Red rail for lost person
            VsRailCard(
              railColor: VsColors.emergencyRed,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: VsColors.emergencyRed.withOpacity(0.1),
                        child: const Text("LOST PERSON", style: TextStyle(color: VsColors.emergencyRed, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                      Text("2 hours ago", style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.person, color: Colors.grey, size: 40),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Sita Tai, Age 55", style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text("Wearing green saree, last seen near Jejuri halt.", style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: VsColors.terracotta,
                        side: const BorderSide(color: VsColors.terracotta),
                      ),
                      onPressed: () {},
                      child: const Text("Report a sighting"),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: VsDimens.sectionGap),
            
            // Gold rail for lost item
            VsRailCard(
              railColor: VsColors.alertGold,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: VsColors.goldContainer,
                        child: const Text("LOST ITEM", style: TextStyle(color: VsColors.alertGold, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                      Text("5 hours ago", style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text("Black leather wallet", style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text("With red thread around edge. Contains ID cards.", style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: VsColors.terracotta,
                        side: const BorderSide(color: VsColors.terracotta),
                      ),
                      onPressed: () {},
                      child: const Text("Report a sighting"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: VsColors.terracotta,
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text("Report"),
      ),
    );
  }
}
