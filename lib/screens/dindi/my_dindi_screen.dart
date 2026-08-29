import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_zone_badge.dart';

class MyDindiScreen extends StatelessWidget {
  const MyDindiScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Dindi"),
        backgroundColor: VsColors.cream,
        elevation: 0,
        foregroundColor: VsColors.ink,
        actions: [
          IconButton(icon: const Icon(Icons.person_add), onPressed: () {}),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("ID: 4827", style: Theme.of(context).textTheme.titleMedium),
                  Text("3 / 10 members", style: Theme.of(context).textTheme.labelLarge?.copyWith(color: VsColors.inkVariant)),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: VsDimens.navSafeBottom),
                children: [
                  _buildMemberRow(context, "Ramdas More (You)", "Leader", ZoneStatus.within),
                  _buildMemberRow(context, "Ganesh Kadam", "650m away", ZoneStatus.outside, distance: "650m away"),
                  _buildMemberRow(context, "Sita Tai", "Last seen 2h ago", ZoneStatus.unknown),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberRow(BuildContext context, String name, String subtitle, ZoneStatus status, {String? distance}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: VsColors.goldContainer,
        child: Text(name[0], style: const TextStyle(color: VsColors.alertGold, fontWeight: FontWeight.bold)),
      ),
      title: Text(name, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(subtitle, style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 8),
          VsZoneBadge(status: status, distanceText: distance),
        ],
      ),
      trailing: const Icon(Icons.chevron_right, color: VsColors.outline),
      onTap: () {
        // Navigate to member profile
      },
    );
  }
}
