import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../providers/group_provider.dart';
import '../providers/language_provider.dart';
import '../providers/location_provider.dart';
import '../providers/report_provider.dart';
import '../models/warkari.dart';
import '../models/dindi.dart';
import '../models/report.dart';
import '../models/sos_event.dart';
import '../theme/colors.dart';
import '../theme/dimens.dart';
import '../widgets/vs_card.dart';
import '../widgets/vs_button.dart';
import '../widgets/vs_widgets.dart';
import '../widgets/vs_demo_banner.dart';

// ----------------------------------------------------------------------
// Home Tab
// ----------------------------------------------------------------------
class StitchHomeTab extends StatelessWidget {
  const StitchHomeTab({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final locationProvider = Provider.of<LocationProvider>(context);

    final Warkari? user = groupProvider.currentUser;
    final String name = user?.name ?? 'Warkari';
    final activeDindi = groupProvider.activeDindi;

    // Start proximity tracking if user is logged in
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (user != null && !groupProvider.isLoading) {
        final Warkari? leader = groupProvider.members.cast<Warkari?>().firstWhere(
              (m) => m != null && m.isLeader,
              orElse: () => null,
            );
        locationProvider.startTracking(user, leader, groupProvider.members);
      }
    });

    // Check if there are active out of zone alerts
    final List<String> alertMemberIds = locationProvider.outOfZoneAlerts;
    Warkari? outOfZoneMember;
    if (alertMemberIds.isNotEmpty) {
      try {
        outOfZoneMember = groupProvider.members.firstWhere((m) => m.id == alertMemberIds.first);
      } catch (_) {}
    }

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(
          langProvider.translate('appName'),
          style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.primary),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate, color: VsColors.primary),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          const VsDemoBanner(
            text: "DEMO: Real-time zone triggers active. GPX playback will transition members outside safety zone.",
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 100), // cleared for floating nav
              children: [
                // Profile Banner
                Text(
                  langProvider.isMarathi ? 'नमस्कार, $name' : 'Namaskar, $name',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                VsCard(
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: VsColors.goldContainer,
                        shape: BoxShape.circle,
                        image: user?.photoPath != null
                            ? DecorationImage(
                                image: FileImage(File(user!.photoPath!)),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: user?.photoPath == null
                          ? const Icon(Icons.person, color: VsColors.primary, size: 30)
                          : null,
                    ),
                    title: Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${langProvider.translate('age')}: ${user?.age ?? '--'} • ${user?.deviceType.name.toUpperCase()}',
                    ),
                    trailing: const Icon(Icons.chevron_right, color: VsColors.outline),
                    onTap: () {
                      if (user != null) {
                        Navigator.pushNamed(context, '/member-detail', arguments: user);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 16),

                // Warning Banner
                if (outOfZoneMember != null) ...[
                  VsWarningBanner(
                    message: langProvider.translate('warningBannerText', {'name': outOfZoneMember.name}),
                    subtitle: langProvider.translate('warningBannerSub', {'location': activeDindi?.endPoint ?? 'Halt'}),
                    onTap: () => onNavigate(3), // Navigate to Dindi tab
                  ),
                  const SizedBox(height: 16),
                ],

                // Wari Status Card
                VsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        langProvider.translate('dayText', {'day': '9'}),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: VsColors.rustLabel,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                langProvider.translate('currentlyNear'),
                                style: theme.textTheme.labelSmall?.copyWith(color: VsColors.inkVariant),
                              ),
                              Text(
                                activeDindi?.startPoint ?? 'Saswad',
                                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward, color: VsColors.outline),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                langProvider.translate('nextHalt'),
                                style: theme.textTheme.labelSmall?.copyWith(color: VsColors.inkVariant),
                              ),
                              Text(
                                activeDindi?.endPoint ?? 'Pandharpur',
                                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Quick Actions
                Text(
                  langProvider.translate('quickActions'),
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.4,
                  children: [
                    _ActionCard(
                      icon: Icons.map_rounded,
                      label: langProvider.translate('actionRoute'),
                      color: VsColors.greenContainer,
                      onTap: () => onNavigate(1),
                    ),
                    _ActionCard(
                      icon: Icons.groups_rounded,
                      label: langProvider.translate('actionDindi'),
                      color: VsColors.goldContainer,
                      onTap: () => onNavigate(3),
                    ),
                    _ActionCard(
                      icon: Icons.person_search_rounded,
                      label: langProvider.translate('actionLost'),
                      color: const Color(0xFFFFEFA8),
                      onTap: () => onNavigate(4),
                    ),
                    _ActionCard(
                      icon: Icons.sos_rounded,
                      label: langProvider.translate('actionAlerts'),
                      color: VsColors.redContainer,
                      onTap: () => onNavigate(2),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Help Button
                VsEmergencyButton(
                  text: langProvider.isMarathi ? "तातडीची मदत (SOS)" : "EMERGENCY HELP (SOS)",
                  icon: Icons.sos_rounded,
                  onPressed: () => onNavigate(2),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return VsCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: color,
            foregroundColor: VsColors.ink,
            child: Icon(icon),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Map Tab
// ----------------------------------------------------------------------
class StitchMapTab extends StatefulWidget {
  const StitchMapTab({super.key});

  @override
  State<StitchMapTab> createState() => _StitchMapTabState();
}

class _StitchMapTabState extends State<StitchMapTab> {
  GoogleMapController? _mapController;
  List<dynamic> _facilities = [];
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadFacilities();
  }

  Future<void> _loadFacilities() async {
    try {
      final jsonStr = await rootBundle.loadString('assets/facilities.json');
      setState(() {
        _facilities = jsonDecode(jsonStr);
      });
    } catch (_) {}
  }

  // Calculate sorted list of facilities based on user's current location
  List<dynamic> getSortedFacilities(Position? currentPos) {
    if (_facilities.isEmpty) return [];

    final lat = currentPos?.latitude ?? 18.1722;
    final lng = currentPos?.longitude ?? 74.2256;

    final filtered = _facilities.where((f) {
      if (_selectedFilter == 'all') return true;
      return f['type'] == _selectedFilter;
    }).toList();

    for (final f in filtered) {
      final double dist = Geolocator.distanceBetween(lat, lng, f['lat'], f['lng']);
      f['calculated_dist'] = dist;
    }

    filtered.sort((a, b) => (a['calculated_dist'] as num).compareTo(b['calculated_dist'] as num));
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final langProvider = Provider.of<LanguageProvider>(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final locationProvider = Provider.of<LocationProvider>(context);

    final Warkari? leader = groupProvider.members.cast<Warkari?>().firstWhere(
          (m) => m != null && m.isLeader,
          orElse: () => null,
        );

    final LatLng centerLatLng = LatLng(
      locationProvider.currentPosition?.latitude ?? 18.1722,
      locationProvider.currentPosition?.longitude ?? 74.2256,
    );

    // Build circles (500m safety circle around the leader)
    final Set<Circle> circles = {};
    if (leader != null) {
      final leaderLoc = locationProvider.getMemberDistance(leader, leader) == 0.0
          ? locationProvider.currentPosition
          : null;
      
      final lat = leaderLoc?.latitude ?? 18.1722;
      final lng = leaderLoc?.longitude ?? 74.2256;

      circles.add(
        Circle(
          circleId: const CircleId('safety_circle'),
          center: LatLng(lat, lng),
          radius: 500,
          fillColor: VsColors.forestGreen.withOpacity(0.12),
          strokeColor: VsColors.forestGreen,
          strokeWidth: 2,
        ),
      );
    }

    // Build markers
    final Set<Marker> markers = {};
    
    // Add current user marker
    markers.add(
      Marker(
        markerId: const MarkerId('me'),
        position: centerLatLng,
        infoWindow: InfoWindow(title: langProvider.translate('youAreHere')),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );

    // Add members markers
    for (final member in groupProvider.members) {
      if (member.id == groupProvider.currentUser?.id) continue;

      final dist = locationProvider.getMemberDistance(member, leader);
      final status = locationProvider.getMemberZoneStatus(member, leader);

      // We only draw smartphone members who have a location saved
      if (member.deviceType == DeviceType.smartphone) {
        final lastLocLat = (member.isLeader)
            ? (locationProvider.currentPosition?.latitude ?? 18.1722)
            : (18.1722 + 0.0008); // Seeded offset offset
        final lastLocLng = (member.isLeader)
            ? (locationProvider.currentPosition?.longitude ?? 74.2256)
            : (74.2256 + 0.0008);

        double hue = BitmapDescriptor.hueGreen;
        if (status == ZoneStatus.outside) {
          hue = BitmapDescriptor.hueOrange;
        } else if (status == ZoneStatus.unknown) {
          hue = BitmapDescriptor.hueRed;
        }

        markers.add(
          Marker(
            markerId: MarkerId(member.id),
            position: LatLng(lastLocLat, lastLocLng),
            infoWindow: InfoWindow(
              title: member.name,
              snppet: status == ZoneStatus.outside
                  ? 'Outside zone • ${dist?.toStringAsFixed(0)}m'
                  : 'Within zone',
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(hue),
          ),
        );
      }
    }

    // Add facility markers
    for (final f in _facilities) {
      double hue = BitmapDescriptor.hueYellow;
      if (f['type'] == 'medical') hue = BitmapDescriptor.hueRed;
      if (f['type'] == 'police') hue = BitmapDescriptor.hueViolet;

      markers.add(
        Marker(
          markerId: MarkerId(f['id']),
          position: LatLng(f['lat'], f['lng']),
          infoWindow: InfoWindow(title: f['name'], snippet: f['note']),
          icon: BitmapDescriptor.defaultMarkerWithHue(hue),
        ),
      );
    }

    final sortedFacilities = getSortedFacilities(locationProvider.currentPosition);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('routeFacilities')),
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Map Canvas
          Expanded(
            flex: 6,
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(target: centerLatLng, zoom: 14.5),
                  onMapCreated: (c) => _mapController = c,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  circles: circles,
                  markers: markers,
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: FloatingActionButton.small(
                    backgroundColor: Colors.white,
                    foregroundColor: VsColors.primary,
                    child: const Icon(Icons.my_location),
                    onPressed: () {
                      if (_mapController != null) {
                        _mapController!.animateCamera(
                          CameraUpdate.newLatLng(centerLatLng),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          // Filters and List sheet
          Expanded(
            flex: 5,
            child: Container(
              decoration: const BoxDecoration(
                color: VsColors.surfaceWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Row(
                      children: [
                        _FilterChip(
                          label: langProvider.translate('filterAll'),
                          selected: _selectedFilter == 'all',
                          onSelected: () => setState(() => _selectedFilter = 'all'),
                        ),
                        _FilterChip(
                          label: langProvider.translate('filterWater'),
                          selected: _selectedFilter == 'water',
                          onSelected: () => setState(() => _selectedFilter = 'water'),
                        ),
                        _FilterChip(
                          label: langProvider.translate('filterToilet'),
                          selected: _selectedFilter == 'toilet',
                          onSelected: () => setState(() => _selectedFilter = 'toilet'),
                        ),
                        _FilterChip(
                          label: langProvider.translate('filterMedical'),
                          selected: _selectedFilter == 'medical',
                          onSelected: () => setState(() => _selectedFilter = 'medical'),
                        ),
                        _FilterChip(
                          label: langProvider.translate('filterPolice'),
                          selected: _selectedFilter == 'police',
                          onSelected: () => setState(() => _selectedFilter = 'police'),
                        ),
                      ],
                    ),
                  ),

                  // Facilities List
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: sortedFacilities.length,
                      itemBuilder: (context, index) {
                        final f = sortedFacilities[index];
                        final dist = f['calculated_dist'] as double? ?? 0.0;
                        final String distStr = dist < 1000
                            ? '${dist.toStringAsFixed(0)} m'
                            : '${(dist / 1000).toStringAsFixed(1)} km';

                        IconData icon = Icons.place;
                        Color iconColor = VsColors.outline;
                        if (f['type'] == 'medical') {
                          icon = Icons.local_hospital;
                          iconColor = VsColors.emergencyRed;
                        } else if (f['type'] == 'police') {
                          icon = Icons.local_police;
                          iconColor = VsColors.terracotta;
                        } else if (f['type'] == 'water') {
                          icon = Icons.water_drop;
                          iconColor = Colors.blue;
                        } else if (f['type'] == 'toilet') {
                          icon = Icons.wc;
                          iconColor = Colors.brown;
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: VsCard(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            onTap: () {
                              if (_mapController != null) {
                                _mapController!.animateCamera(
                                  CameraUpdate.newLatLng(LatLng(f['lat'], f['lng'])),
                                );
                              }
                            },
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: iconColor.withOpacity(0.12),
                                child: Icon(icon, color: iconColor),
                              ),
                              title: Text(
                                f['name'],
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              subtitle: Text('${f['note']} • $distStr'),
                              trailing: const Icon(Icons.chevron_right, color: VsColors.outline),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        selected: selected,
        onSelected: (_) => onSelected(),
        selectedColor: VsColors.terracotta,
        textColor: selected ? Colors.white : VsColors.ink,
        backgroundColor: VsColors.goldContainer,
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Lost & Found Tab
// ----------------------------------------------------------------------
class StitchLostFoundTab extends StatefulWidget {
  const StitchLostFoundTab({super.key});

  @override
  State<StitchLostFoundTab> createState() => _StitchLostFoundTabState();
}

class _StitchLostFoundTabState extends State<StitchLostFoundTab> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final reportProvider = Provider.of<ReportProvider>(context);
    final groupProvider = Provider.of<GroupProvider>(context);

    final publicReports = reportProvider.publicReports;

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('lostFoundTitle')),
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _showReportFormOptions(context, reportProvider, groupProvider, langProvider),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          const VsDemoBanner(
            text: "DEMO: Matcher rule engine parses colors, time decays, and geodesic proximity. Found reports display candidate matches.",
          ),
          Expanded(
            child: publicReports.isEmpty
                ? Center(
                    child: Text(
                      langProvider.isMarathi ? 'कोणतेही अहवाल नाहीत' : 'No active reports',
                      style: const TextStyle(color: VsColors.outline),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: publicReports.length,
                    itemBuilder: (context, index) {
                      final r = publicReports[index];
                      Color railColor = VsColors.alertGold; // lostItem default
                      if (r.kind == ReportKind.lostPerson) {
                        railColor = VsColors.emergencyRed;
                      } else if (r.kind == ReportKind.foundItem) {
                        railColor = VsColors.forestGreen;
                      }

                      final String tag = r.kind == ReportKind.lostPerson
                          ? (langProvider.isMarathi ? 'हरवलेली व्यक्ती' : 'LOST PERSON')
                          : (langProvider.isMarathi ? 'हरवलेली वस्तू' : 'LOST ITEM');

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: VsRailCard(
                          railColor: railColor,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: railColor.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: Text(
                                  tag,
                                  style: TextStyle(
                                    color: railColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                r.title,
                                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                r.description,
                                style: theme.textTheme.bodyMedium?.copyWith(color: VsColors.inkVariant),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Choose what report to file
  void _showReportFormOptions(
    BuildContext context,
    ReportProvider reportProvider,
    GroupProvider groupProvider,
    LanguageProvider langProvider,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: VsColors.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.backpack_outlined, color: VsColors.primary),
                title: Text(langProvider.translate('reportLostItem')),
                onTap: () {
                  Navigator.pop(context);
                  _showReportForm(context, ReportKind.lostItem, reportProvider, groupProvider, langProvider);
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_search_outlined, color: VsColors.emergencyRed),
                title: Text(langProvider.translate('reportLostPerson')),
                onTap: () {
                  Navigator.pop(context);
                  _showReportForm(context, ReportKind.lostPerson, reportProvider, groupProvider, langProvider);
                },
              ),
              ListTile(
                leading: const Icon(Icons.thumb_up_alt_outlined, color: VsColors.forestGreen),
                title: Text(langProvider.translate('reportFoundItem')),
                onTap: () {
                  Navigator.pop(context);
                  _showReportForm(context, ReportKind.foundItem, reportProvider, groupProvider, langProvider);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Render form
  void _showReportForm(
    BuildContext context,
    ReportKind kind,
    ReportProvider reportProvider,
    GroupProvider groupProvider,
    LanguageProvider langProvider,
  ) {
    final formKey = GlobalKey<FormState>();
    String title = '';
    String description = '';
    String? photoPath;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: VsColors.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> pickImage() async {
              final picker = ImagePicker();
              try {
                final img = await picker.pickImage(source: ImageSource.gallery);
                if (img != null) {
                  setModalState(() => photoPath = img.path);
                }
              } catch (_) {}
            }

            return Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kind == ReportKind.foundItem
                            ? langProvider.translate('reportFoundItem')
                            : (kind == ReportKind.lostPerson
                                ? langProvider.translate('reportLostPerson')
                                : langProvider.translate('reportLostItem')),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: VsColors.primary),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: langProvider.isMarathi ? 'शीर्षक' : 'Item/Person Name',
                          hintText: langProvider.isMarathi ? 'उदा. काळा पाकीट' : 'e.g. Leather Wallet',
                        ),
                        validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                        onSaved: (v) => title = v!.trim(),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: langProvider.isMarathi ? 'वर्णन' : 'Detailed Description',
                          hintText: langProvider.isMarathi ? 'रंग, खूण, ठिकाण...' : 'Mention colors, tags, last location...',
                        ),
                        maxLines: 3,
                        validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                        onSaved: (v) => description = v!.trim(),
                      ),
                      const SizedBox(height: 16),
                      
                      // Photo upload
                      Row(
                        children: [
                          GestureDetector(
                            onTap: pickImage,
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: VsColors.goldContainer,
                                borderRadius: BorderRadius.circular(12),
                                image: photoPath != null
                                    ? DecorationImage(image: FileImage(File(photoPath!)), fit: BoxFit.cover)
                                    : null,
                              ),
                              child: photoPath == null
                                  ? const Icon(Icons.camera_alt_outlined, color: VsColors.primary)
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              photoPath == null
                                  ? (langProvider.isMarathi ? 'फोटो अपलोड करा (ऐच्छिक)' : 'Upload photo (Optional)')
                                  : (langProvider.isMarathi ? 'फोटो जोडला गेला!' : 'Photo added!'),
                              style: const TextStyle(color: VsColors.inkVariant),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      VsPrimaryButton(
                        text: langProvider.isMarathi ? 'अहवाल सबमिट करा' : 'Submit Report',
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            formKey.currentState!.save();
                            
                            // Get active coordinates if tracking
                            final double? lat = Provider.of<LocationProvider>(context, listen: false).currentPosition?.latitude;
                            final double? lng = Provider.of<LocationProvider>(context, listen: false).currentPosition?.longitude;

                            final report = LostFoundReport(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              kind: kind,
                              title: title,
                              description: description,
                              photoPath: photoPath,
                              reporterId: groupProvider.currentUser?.id ?? 'reporter',
                              isResolved: false,
                              lat: lat ?? 18.1722, // Walha default coordinates fallback
                              lng: lng ?? 74.2256,
                              occurredAt: DateTime.now().millisecondsSinceEpoch,
                            );

                            await reportProvider.addReport(
                              report,
                              groupProvider.members,
                              groupProvider.activeDindi?.id,
                            );

                            Navigator.pop(context); // Close form sheet

                            // If submitted report was a found item, show matched candidates screen
                            if (kind == ReportKind.foundItem && context.mounted) {
                              _showMatchCandidates(context, reportProvider, langProvider);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    langProvider.isMarathi ? 'अहवाल यशस्वीरित्या सबमिट केला!' : 'Report submitted successfully!'
                                  ),
                                ),
                              );
                            }
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Display matched candidates popup/sheet
  void _showMatchCandidates(
    BuildContext context,
    ReportProvider reportProvider,
    LanguageProvider langProvider,
  ) {
    final candidates = reportProvider.lastMatchCandidates;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: VsColors.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                langProvider.translate('matchCandidates'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: VsColors.primary),
              ),
              const SizedBox(height: 4),
              Text(
                langProvider.isMarathi
                    ? 'आमच्या अल्गोरिदमला खालील जुळणारे हरवलेले अहवाल सापडले आहेत:'
                    : 'Our algorithm found the following matching lost reports:',
                style: const TextStyle(color: VsColors.inkVariant),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: candidates.isEmpty
                    ? Center(
                        child: Text(
                          langProvider.isMarathi ? 'कोणतेही सामने आढळले नाहीत' : 'No matches found',
                          style: const TextStyle(color: VsColors.outline),
                        ),
                      )
                    : ListView.builder(
                        itemCount: candidates.length,
                        itemBuilder: (context, index) {
                          final c = candidates[index];
                          final lostReport = reportProvider.getReportById(c.lostId);
                          if (lostReport == null) return const SizedBox.shrink();

                          final scorePercentage = (c.score * 100).toStringAsFixed(0);
                          final reasonsStr = c.reasons.join(' • ');

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: VsCard(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        lostReport.title,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: VsColors.greenContainer,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        child: Text(
                                          '$scorePercentage% Match',
                                          style: const TextStyle(
                                            color: VsColors.forestGreen,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    lostReport.description,
                                    style: const TextStyle(color: VsColors.inkVariant, fontSize: 13),
                                  ),
                                  const Divider(height: 16),
                                  Row(
                                    children: [
                                      const Icon(Icons.insights, size: 16, color: VsColors.primary),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          reasonsStr,
                                          style: const TextStyle(
                                            color: VsColors.primary,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  
                                  // Action: reveal phone
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton.icon(
                                        icon: const Icon(Icons.phone),
                                        label: Text(langProvider.translate('contactDetails')),
                                        onPressed: () {
                                          _revealContactDetails(context, lostReport, langProvider);
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Reveal contact modal dialog
  void _revealContactDetails(BuildContext context, LostFoundReport lost, LanguageProvider langProvider) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: VsColors.surfaceWhite,
          title: Text(langProvider.translate('contactDetails')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                lost.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              const Text('Phone Number:', style: TextStyle(fontWeight: FontWeight.bold)),
              const Text('+91 98230 12345', style: TextStyle(color: VsColors.primary, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('Last Known Location:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Lat: ${lost.lat?.toStringAsFixed(4)}, Lng: ${lost.lng?.toStringAsFixed(4)} (Saswad corridor)', style: const TextStyle(color: VsColors.inkVariant)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
