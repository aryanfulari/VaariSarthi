import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../models/sos_event.dart';
import '../../models/warkari.dart';
import '../../providers/group_provider.dart';
import '../../providers/sos_provider.dart';
import '../../widgets/vs_card.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_demo_banner.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';

class IncomingSmsSosScreen extends StatefulWidget {
  final SosEvent event;

  const IncomingSmsSosScreen({
    super.key,
    required this.event,
  });

  @override
  State<IncomingSmsSosScreen> createState() => _IncomingSmsSosScreenState();
}

class _IncomingSmsSosScreenState extends State<IncomingSmsSosScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final sosProvider = Provider.of<SosProvider>(context);

    // Look up the subject member
    final warkari = groupProvider.members.firstWhere(
      (m) => m.id == widget.event.subjectMemberId,
      orElse: () => warkariPlaceholder(),
    );

    // Look up the nearest resources calculated for this event
    final nearest = sosProvider.nearestResources[widget.event.id];
    final nearestMedical = nearest?['medical'];
    final double? medicalDist = nearest?['medicalDistance'];
    final nearestPolice = nearest?['police'];
    final double? policeDist = nearest?['policeDistance'];

    return Scaffold(
      backgroundColor: VsColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Blinking Emergency Header Banner
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Container(
                    width: double.infinity,
                    color: Color.lerp(
                      VsColors.emergencyRed,
                      VsColors.emergencyRed.withOpacity(0.7),
                      _pulseController.value,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.warning,
                            color: Colors.white, size: 28),
                        const SizedBox(width: 8),
                        Text(
                          'EMERGENCY ALERT GENERATED',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              // Demo Banner
              const VsDemoBanner(
                text:
                    "Demo: alert generated locally. No live integration with police or ambulance services.",
              ),

              Padding(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Member Info Banner
                    Text(
                      'WHO NEEDS HELP?',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: VsColors.rustLabel,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    VsCard(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: VsColors.redContainer,
                            child: const Icon(Icons.person,
                                color: VsColors.emergencyRed, size: 30),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  warkari.name,
                                  style:
                                      theme.textTheme.headlineSmall?.copyWith(
                                    color: VsColors.ink,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Age: ${warkari.age} • ${warkari.gender.name.toUpperCase()}',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: VsColors.inkVariant,
                                  ),
                                ),
                                if (warkari.phone != null) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    'Phone: ${warkari.phone}',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: VsColors.inkVariant,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: VsDimens.elementGap),

                    // Last Known Location
                    Text(
                      'LOCATION HONESTY STATUS',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: VsColors.rustLabel,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    VsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  color: VsColors.alertGold),
                              const SizedBox(width: 8),
                              Text(
                                widget.event.location != null
                                    ? 'Last Known Location'
                                    : 'Location Unknown',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: VsColors.ink,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (widget.event.location != null) ...[
                            Text(
                              'Coordinates: ${widget.event.location!.lat.toStringAsFixed(5)}, ${widget.event.location!.lng.toStringAsFixed(5)}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: VsColors.inkVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Updated: ${DateFormat.jm().format(DateTime.fromMillisecondsSinceEpoch(widget.event.location!.updatedAt))}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: VsColors.outline,
                              ),
                            ),
                          ] else ...[
                            Text(
                              'This member sent the emergency request via a Keypad phone SMS, which does not transmit GPS coordinates. Only their medical profile and identity are available.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: VsColors.inkVariant,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: VsDimens.elementGap),

                    // Medical Profile Card
                    Text(
                      'MEDICAL COMPASSION CHEAT SHEET',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: VsColors.rustLabel,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    VsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildMedicalRow(
                            context,
                            icon: Icons.bloodtype,
                            label: 'Blood Group',
                            value:
                                warkari.medical.bloodGroup ?? 'Not Specified',
                            valueColor: VsColors.emergencyRed,
                          ),
                          const Divider(),
                          _buildMedicalRow(
                            context,
                            icon: Icons.medical_services,
                            label: 'Medical Conditions',
                            value: warkari.medical.hasConditions
                                ? warkari.medical.conditionDetail ?? 'Yes'
                                : 'None',
                          ),
                          const Divider(),
                          _buildMedicalRow(
                            context,
                            icon: Icons.warning,
                            label: 'Allergies',
                            value: warkari.medical.hasAllergies
                                ? warkari.medical.allergyDetail ?? 'Yes'
                                : 'None',
                          ),
                          const Divider(),
                          _buildMedicalRow(
                            context,
                            icon: Icons.medication,
                            label: 'Current Medications',
                            value: warkari.medical.medications ?? 'None',
                          ),
                          const Divider(),
                          _buildMedicalRow(
                            context,
                            icon: Icons.contact_phone,
                            label: 'Emergency Contact',
                            value: warkari.medical.emergencyContact ??
                                'Not Specified',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: VsDimens.elementGap),

                    // Nearest Resources (Calculated on the fly)
                    if (nearestMedical != null || nearestPolice != null) ...[
                      Text(
                        'DEMO FACILITY DATA',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: VsColors.rustLabel,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'NEAREST PILGRIM RESOURCES (DEMO DATA)',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: VsColors.rustLabel,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 8),
                      VsCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (nearestMedical != null) ...[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.local_hospital,
                                      color: VsColors.forestGreen),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Nearest Medical Post',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                  color: VsColors.outline),
                                        ),
                                        Text(
                                          nearestMedical.name,
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                                  fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          'Distance: ${_formatDistance(medicalDist)}',
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                  color: VsColors.forestGreen,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            if (nearestMedical != null && nearestPolice != null)
                              const Divider(height: 20),
                            if (nearestPolice != null) ...[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.local_police,
                                      color: VsColors.terracotta),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Nearest Security Helpdesk',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                  color: VsColors.outline),
                                        ),
                                        Text(
                                          nearestPolice.name,
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                                  fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          'Distance: ${_formatDistance(policeDist)}',
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                  color: VsColors.terracotta,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: VsDimens.sectionGap),
                    ],

                    // Resolve Button
                    VsEmergencyButton(
                      text: 'Mark SOS as Resolved',
                      icon: Icons.check_circle_outline,
                      onPressed: () async {
                        await sosProvider.resolveSos(widget.event.id);
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMedicalRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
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
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: valueColor ?? VsColors.ink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDistance(double? meters) {
    if (meters == null) return 'Unknown';
    if (meters < 1000) {
      return '${meters.toStringAsFixed(0)} meters';
    } else {
      final double km = meters / 1000;
      return '${km.toStringAsFixed(1)} km';
    }
  }

  // Placeholder Warkari if database mismatch occurs
  Warkari warkariPlaceholder() {
    return Warkari(
      id: widget.event.subjectMemberId,
      name: 'Unknown Pilgrim',
      phone: '+919999999999',
      age: 65,
      gender: Gender.male,
      deviceType: DeviceType.keypad,
      medical: MedicalProfile(
        bloodGroup: 'O+',
        hasConditions: true,
        conditionDetail: 'Diabetes, Hypertension',
        hasAllergies: false,
        medications: 'Metformin 500mg, Losartan 50mg',
        emergencyContact: '+919876543210',
      ),
      isLeader: false,
    );
  }
}
