import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/dindi.dart';
import '../../providers/group_provider.dart';
import '../../providers/language_provider.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_card.dart';
import '../../widgets/vs_button.dart';

class JoinConfirmScreen extends StatelessWidget {
  const JoinConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final dindi = ModalRoute.of(context)!.settings.arguments as Dindi;

    final String leaderName = dindi.leaderName;
    final int memberCount = dindi.members.length;
    // Clamping members count dynamically as per rules
    final String memberCountStr = "$memberCount / ${dindi.maxSize}";

    return Scaffold(
      backgroundColor: VsColors.surfaceBright,
      appBar: AppBar(
        title: Text(langProvider.translate('confirmDindiTitle')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                langProvider.translate('isThisYourDindi'),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: VsColors.ink,
                ),
              ),
              const SizedBox(height: 24),
              
              // Dindi Profile Card
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: const BoxDecoration(
                            color: VsColors.goldContainer,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.groups_rounded,
                            color: VsColors.primary,
                            size: 36,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dindi.name,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: VsColors.ink,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${langProvider.translate('yourDindiId')}: ${dindi.id}',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: VsColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    
                    // Leader Row
                    Row(
                      children: [
                        const Icon(Icons.person, color: VsColors.inkVariant, size: 20),
                        const SizedBox(width: 12),
                        Text(
                          '${langProvider.translate('leaderText')}: ',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.ink),
                        ),
                        Text(
                          leaderName,
                          style: const TextStyle(color: VsColors.inkVariant),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    // Members Row
                    Row(
                      children: [
                        const Icon(Icons.people, color: VsColors.inkVariant, size: 20),
                        const SizedBox(width: 12),
                        Text(
                          '${langProvider.translate('membersText')}: ',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.ink),
                        ),
                        Text(
                          memberCountStr,
                          style: const TextStyle(color: VsColors.inkVariant),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    // Route/Location Row
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: VsColors.inkVariant, size: 20),
                        const SizedBox(width: 12),
                        Text(
                          '${langProvider.translate('locationText')}: ',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.ink),
                        ),
                        Expanded(
                          child: Text(
                            '${dindi.startPoint} to ${dindi.endPoint}',
                            style: const TextStyle(color: VsColors.inkVariant),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              
              // Action Buttons
              VsPrimaryButton(
                text: langProvider.translate('confirmJoinBtn'),
                icon: Icons.check_circle_outline,
                onPressed: () async {
                  try {
                    await groupProvider.joinGroup(dindi.id);
                    if (context.mounted) {
                      Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error joining: $e')),
                      );
                    }
                  }
                },
              ),
              const SizedBox(height: 12),
              
              SizedBox(
                width: double.infinity,
                height: VsDimens.buttonHeight,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: VsColors.primary, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(VsDimens.cardRadius),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    langProvider.translate('cancelWrongDindi'),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: VsColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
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
