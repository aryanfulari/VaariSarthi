import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/warkari.dart';
import '../../providers/group_provider.dart';
import '../../providers/sos_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/location_provider.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_card.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_demo_banner.dart';

// ----------------------------------------------------------------------
// SOS Picker Screen - "Who needs help?"
// ----------------------------------------------------------------------
class SosPickerScreen extends StatelessWidget {
  const SosPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    // List all group members including current user
    final List<Warkari> members = groupProvider.members;

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('whoNeedsHelp')),
        foregroundColor: VsColors.primary,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const VsDemoBanner(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                itemCount: members.length,
                itemBuilder: (context, index) {
                  final member = members[index];
                  final String relationLabel = member.id == groupProvider.currentUser?.id
                      ? (langProvider.isMarathi ? 'मी (स्वतः)' : 'Myself')
                      : (member.isLeader ? (langProvider.isMarathi ? 'दिंडी प्रमुख' : 'Dindi Leader') : '');

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: VsCard(
                      padding: EdgeInsets.zero,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/sos-profile',
                          arguments: member,
                        );
                      },
                      child: Container(
                        height: 56, // Enforced 56px member row height
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: VsColors.goldContainer,
                                shape: BoxShape.circle,
                                image: member.photoPath != null
                                    ? DecorationImage(
                                        image: FileImage(File(member.photoPath!)),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: member.photoPath == null
                                  ? const Icon(Icons.person, color: VsColors.primary, size: 20)
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    member.name,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: VsColors.ink,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (relationLabel.isNotEmpty)
                                    Text(
                                      relationLabel,
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: VsColors.rustLabel,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Text(
                              '${langProvider.translate('age')}: ${member.age}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: VsColors.inkVariant,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.chevron_right, color: VsColors.outline),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// SOS Profile Screen - Preview Medical Sheet & Confirm
// ----------------------------------------------------------------------
class SosProfileScreen extends StatelessWidget {
  const SosProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final sosProvider = Provider.of<SosProvider>(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final locationProvider = Provider.of<LocationProvider>(context);
    
    final Warkari member = ModalRoute.of(context)!.settings.arguments as Warkari;
    final med = member.medical;

    // Check last known location source
    final leader = groupProvider.members.cast<Warkari?>().firstWhere(
          (m) => m != null && m.isLeader,
          orElse: () => null,
        );
    final zoneStatus = locationProvider.getMemberZoneStatus(member, leader);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('confirmSosTitle')),
        foregroundColor: VsColors.primary,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const VsDemoBanner(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Member Header
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: VsColors.goldContainer,
                              shape: BoxShape.circle,
                              image: member.photoPath != null
                                  ? DecorationImage(
                                      image: FileImage(File(member.photoPath!)),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: member.photoPath == null
                                ? const Icon(Icons.person, color: VsColors.primary, size: 40)
                                : null,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            member.name,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: VsColors.ink,
                            ),
                          ),
                          Text(
                            '${langProvider.translate('age')}: ${member.age} • ${langProvider.translate('gender')}: ${member.gender.name.toUpperCase()}',
                            style: const TextStyle(color: VsColors.inkVariant),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Medical Payload Details
                    Text(
                      langProvider.translate('medicalTitle').toUpperCase(),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: VsColors.rustLabel,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    VsCard(
                      child: Column(
                        children: [
                          _MedicalRow(
                            label: langProvider.translate('bloodGroup'),
                            value: med.bloodGroup ?? '--',
                          ),
                          const Divider(),
                          _MedicalRow(
                            label: langProvider.translate('medicalConditions'),
                            value: med.hasConditions ? (med.conditionDetail ?? 'Yes') : 'None',
                          ),
                          const Divider(),
                          _MedicalRow(
                            label: langProvider.translate('dailyMeds'),
                            value: med.medications ?? 'None',
                          ),
                          const Divider(),
                          _MedicalRow(
                            label: langProvider.translate('emergencyContact'),
                            value: med.emergencyContact ?? '--',
                          ),
                          const Divider(),
                          
                          // Location line: labelled "Last known location" if source is not live
                          _MedicalRow(
                            label: zoneStatus == ZoneStatus.unknown
                                ? 'Last known location'
                                : 'Live GPS location',
                            value: zoneStatus == ZoneStatus.unknown
                                ? 'Offline (No live coordinates)'
                                : 'Active GPS Tracking',
                            valueColor: zoneStatus == ZoneStatus.unknown
                                ? VsColors.outline
                                : VsColors.forestGreen,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),

                    VsEmergencyButton(
                      text: langProvider.translate('confirmSosBtn'),
                      icon: Icons.sos,
                      onPressed: () async {
                        // Get current coordinates for the payload
                        final double? lat = locationProvider.currentPosition?.latitude;
                        final double? lng = locationProvider.currentPosition?.longitude;
                        final loc = MemberLocation(
                          memberId: member.id,
                          lat: lat ?? 18.1722,
                          lng: lng ?? 74.2256,
                          updatedAt: DateTime.now().millisecondsSinceEpoch,
                          source: locationProvider.currentPosition != null
                              ? LocationSource.liveGps
                              : LocationSource.lastKnown,
                        );

                        await sosProvider.triggerSmartphoneSos(
                          subject: member,
                          raisedBy: groupProvider.currentUser,
                          location: loc,
                        );

                        if (context.mounted) {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/sos-active',
                            (route) => false,
                            arguments: member,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MedicalRow extends StatelessWidget {
  const _MedicalRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.ink),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: valueColor ?? VsColors.inkVariant,
                fontWeight: valueColor != null ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------------
// SOS Active Screen - Emergency Alert Generated
// ----------------------------------------------------------------------
class SosActiveScreen extends StatelessWidget {
  const SosActiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final sosProvider = Provider.of<SosProvider>(context);
    
    final Warkari member = ModalRoute.of(context)!.settings.arguments as Warkari;

    return Scaffold(
      backgroundColor: VsColors.emergencyRed,
      body: SafeArea(
        child: Column(
          children: [
            // Standard VsDemoBanner with uncolored warning styling
            const VsDemoBanner(
              text: "Demo: alert generated locally. No live integration with police or ambulance services.",
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    
                    // Pulsing Red Alarm graphic
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.gpp_maybe,
                            color: VsColors.emergencyRed,
                            size: 48,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Headline copy: "Emergency alert generated"
                    Text(
                      langProvider.isMarathi ? "आणीबाणी अलर्ट व्युत्पन्न!" : "Emergency alert generated",
                      style: theme.textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      langProvider.isMarathi
                          ? "${member.name} साठी वैद्यकीय आणि स्थान तपशील सामायिक केले गेले आहेत."
                          : "Medical and location details shared with leader and responders for ${member.name}.",
                      style: const TextStyle(color: Colors.white70, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    
                    // Payload Card
                    VsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            langProvider.isMarathi ? "व्युत्पन्न आणीबाणी पेलोड:" : "Generated Emergency Payload:",
                            style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.primary),
                          ),
                          const SizedBox(height: 8),
                          Text('• Subject: ${member.name} (Age ${member.age})'),
                          Text('• Blood Group: ${member.medical.bloodGroup ?? "O+"}'),
                          Text('• Conditions: ${member.medical.hasConditions ? (member.medical.conditionDetail ?? "Yes") : "None"}'),
                          Text('• Emergency Contact: ${member.medical.emergencyContact ?? "--"}'),
                          Text('• Timestamp: ${DateTime.now().hour}:${DateTime.now().minute}'),
                        ],
                      ),
                    ),
                    
                    const Spacer(),
                    
                    // Cancel SOS button
                    SizedBox(
                      width: double.infinity,
                      height: VsDimens.buttonHeight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: VsColors.emergencyRed,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(VsDimens.cardRadius),
                          ),
                        ),
                        onPressed: () {
                          // Clear active SOS status
                          sosProvider.clearActiveSos();
                          Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
                        },
                        child: Text(
                          langProvider.isMarathi ? "रद्द करा (Clear SOS)" : "CLEAR EMERGENCY SOS",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
