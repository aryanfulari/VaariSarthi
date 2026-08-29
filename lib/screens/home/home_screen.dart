import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VsColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: VsDimens.navSafeBottom + 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // TopAppBar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: VsDimens.marginMobile, vertical: VsDimens.base),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Logo Button
                        Container(
                          width: 48,
                          height: 48,
                          decoration: const BoxDecoration(shape: BoxShape.circle),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset('assets/images/logo.jpeg', fit: BoxFit.cover),
                        ),
                        // Language Toggle
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: VsColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.language, size: 16, color: VsColors.primary),
                              SizedBox(width: 4),
                              Text("EN", style: TextStyle(color: VsColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: VsDimens.marginMobile),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 16),
                        // Profile Banner
                        VsCard(
                          child: Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: const BoxDecoration(shape: BoxShape.circle, color: VsColors.surfaceContainerHigh),
                                child: const Icon(Icons.person, color: VsColors.outline, size: 32),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Ramdas More", style: Theme.of(context).textTheme.headlineSmall),
                                    const Text("Age: 62", style: TextStyle(color: VsColors.outline)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: VsColors.outline),
                            ],
                          ),
                        ),

                        const SizedBox(height: VsDimens.sectionGap),

                        // Warning Banner
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDE3CE),
                            borderRadius: BorderRadius.circular(24),
                            border: const Border(left: BorderSide(color: VsColors.alertGold, width: 4)),
                            boxShadow: const [BoxShadow(color: Color(0x141A1A1A), blurRadius: 20, offset: Offset(0, 4))],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.warning, color: VsColors.alertGold),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Ganesh Kadam is outside the Dindi safety zone", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                    const Text("Last known near Walha. Open My Dindi to see position.", style: TextStyle(color: VsColors.onSurfaceVariant, fontSize: 14)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: VsColors.onSurfaceVariant),
                            ],
                          ),
                        ),

                        const SizedBox(height: VsDimens.sectionGap),

                        // Status Card
                        VsCard(
                          child: Column(
                            children: [
                              const Text("DAY 9 OF 21 · WARI YATRA", style: TextStyle(color: Color(0xFFA6462E), fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 14)),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text("Currently near", style: TextStyle(color: VsColors.outline, fontSize: 14)),
                                      Text("Walha", style: Theme.of(context).textTheme.headlineSmall),
                                    ],
                                  ),
                                  const Icon(Icons.arrow_forward, color: VsColors.outline),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      const Text("Next halt", style: TextStyle(color: VsColors.outline, fontSize: 14)),
                                      Text("Lonand", style: Theme.of(context).textTheme.headlineSmall),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: VsDimens.sectionGap),
                        
                        Text("Quick Actions", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),

                        // Quick Actions Grid
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1.2,
                          children: [
                            _buildQuickAction(context, Icons.map, "Route & Facilities", "6 nearby", VsColors.primaryFixed, VsColors.primary),
                            _buildQuickAction(context, Icons.person_search, "Lost & Found", "8 open reports", VsColors.secondaryFixed, VsColors.secondary),
                            _buildQuickAction(context, Icons.groups, "My Dindi", "7 nearby", VsColors.tertiaryFixed, VsColors.tertiary),
                            _buildQuickAction(context, Icons.notifications, "Alerts", "7 active", VsColors.errorContainer, VsColors.error),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Voice Search FAB
            Positioned(
              bottom: 110,
              right: VsDimens.marginMobile,
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: VsColors.emergencyRed,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
                ),
                child: const Icon(Icons.mic, color: VsColors.onPrimary, size: 28),
              ),
            ),

            // Bottom Nav Bar
            Positioned(
              bottom: VsDimens.base,
              left: VsDimens.marginMobile,
              right: VsDimens.marginMobile,
              child: Container(
                height: 72,
                decoration: BoxDecoration(
                  color: VsColors.surfaceWhite.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(36),
                  boxShadow: const [BoxShadow(color: Color(0x141A1A1A), blurRadius: 20, offset: Offset(0, 4))],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem(Icons.home, "Home", true),
                    _buildNavItem(Icons.map, "Map", false),
                    _buildSosNavItem(),
                    _buildNavItem(Icons.groups, "Dindi", false),
                    _buildNavItem(Icons.person_search, "Lost", false),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, IconData icon, String title, String subtitle, Color bgColor, Color iconColor) {
    return VsCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const Spacer(),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(subtitle, style: TextStyle(color: iconColor, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: isActive ? VsColors.primary : VsColors.outline),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(color: isActive ? VsColors.primary : VsColors.outline, fontSize: 10, fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }

  Widget _buildSosNavItem() {
    return Container(
      width: 64,
      height: 64,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        color: VsColors.emergencyRed,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emergency, color: VsColors.onPrimary, size: 28),
          Text("SOS", style: TextStyle(color: VsColors.onPrimary, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
