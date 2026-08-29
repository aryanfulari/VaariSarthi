import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_card.dart';
import '../../widgets/vs_button.dart';

class MemberAddedScreen extends StatelessWidget {
  const MemberAddedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final memberName = ModalRoute.of(context)!.settings.arguments as String? ?? "Vitthal Rao";

    return Scaffold(
      backgroundColor: VsColors.surfaceBright,
      appBar: AppBar(
        title: Text(langProvider.translate('appName')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        automaticallyImplyLeading: false,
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
          padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Success Circle
              Center(
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    color: VsColors.greenContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.check,
                      color: VsColors.forestGreen,
                      size: 48,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                langProvider.translate('memberAddedTitle'),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: VsColors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                langProvider.translate('memberAddedSub'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: VsColors.inkVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Detail Card
              VsCard(
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: VsColors.goldContainer,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person,
                        color: VsColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            memberName,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: VsColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.group,
                                size: 16,
                                color: VsColors.inkVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                langProvider.isMarathi
                                    ? "आपल्या दिंडी गटात जोडले गेले"
                                    : "Added to your Dindi group",
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: VsColors.inkVariant,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // Action Buttons
              VsPrimaryButton(
                text: langProvider.translate('addAnotherMember'),
                icon: Icons.person_add,
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/add-member');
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
                    Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
                  },
                  child: Text(
                    langProvider.translate('goToDashboard'),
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
        onPressed: () {
          // Voice mic action simulation
        },
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}
