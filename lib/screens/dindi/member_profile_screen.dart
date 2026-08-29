import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/warkari.dart';
import '../../providers/group_provider.dart';
import '../../widgets/vs_card.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';

class MemberProfileScreen extends StatelessWidget {
  final Warkari warkari;

  const MemberProfileScreen({
    super.key,
    required this.warkari,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);

    // Check if the current viewer is the group leader
    final bool isUserLeader = groupProvider.currentUser?.isLeader ?? false;
    // Medical details are restricted to the group leader. SOS responders are
    // given the dedicated emergency screen instead of this member profile.
    final bool showMedical = isUserLeader;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Member Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(VsDimens.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Profile Banner
            VsCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: VsColors.goldContainer,
                    child: Text(
                      warkari.name[0].toUpperCase(),
                      style: theme.textTheme.headlineLarge?.copyWith(
                        color: VsColors.terracotta,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          warkari.name,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: VsColors.ink,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'Age: ${warkari.age} • ${warkari.gender.name.toUpperCase()}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: VsColors.inkVariant,
                              ),
                            ),
                          ],
                        ),
                        if (warkari.isLeader) ...[
                          const SizedBox(height: 6),
                          Container(
                            decoration: BoxDecoration(
                              color: VsColors.greenContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            child: Text(
                              'Dindi Leader',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: VsColors.forestGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: VsDimens.elementGap),

            // Device details Card
            VsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Device & Connection',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: VsColors.terracotta,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: VsDimens.elementGap),
                  _buildProfileRow(
                    context,
                    icon: Icons.phone_android,
                    label: 'Device Type',
                    value: warkari.deviceType.name.toUpperCase(),
                  ),
                  const Divider(),
                  _buildProfileRow(
                    context,
                    icon: Icons.phone,
                    label: 'Phone Number',
                    value: warkari.phone ?? 'No Phone Number Registered',
                  ),
                ],
              ),
            ),
            const SizedBox(height: VsDimens.elementGap),

            // Medical Profile Card (Locked to non-leaders)
            VsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Medical Information',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: VsColors.terracotta,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (!showMedical)
                        const Icon(
                          Icons.lock_outline,
                          color: VsColors.emergencyRed,
                          size: 20,
                        ),
                    ],
                  ),
                  const SizedBox(height: VsDimens.elementGap),
                  if (showMedical) ...[
                    _buildProfileRow(
                      context,
                      icon: Icons.bloodtype,
                      label: 'Blood Group',
                      value: warkari.medical.bloodGroup ?? 'Not Specified',
                    ),
                    const Divider(),
                    _buildProfileRow(
                      context,
                      icon: Icons.medical_services,
                      label: 'Medical Conditions',
                      value: warkari.medical.hasConditions
                          ? warkari.medical.conditionDetail ?? 'Yes'
                          : 'None',
                    ),
                    const Divider(),
                    _buildProfileRow(
                      context,
                      icon: Icons.warning_amber_rounded,
                      label: 'Allergies',
                      value: warkari.medical.hasAllergies
                          ? warkari.medical.allergyDetail ?? 'Yes'
                          : 'None',
                    ),
                    const Divider(),
                    _buildProfileRow(
                      context,
                      icon: Icons.medication,
                      label: 'Current Medications',
                      value: warkari.medical.medications ?? 'None',
                    ),
                    const Divider(),
                    _buildProfileRow(
                      context,
                      icon: Icons.contact_emergency,
                      label: 'Emergency Contact',
                      value:
                          warkari.medical.emergencyContact ?? 'Not Specified',
                    ),
                  ] else ...[
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Column(
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 40,
                              color: VsColors.outline.withOpacity(0.5),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Medical Information Protected',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: VsColors.ink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Only shared with the group leader and responders during an active emergency.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: VsColors.inkVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: VsColors.inkVariant, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: VsColors.outline,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: VsColors.ink,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
