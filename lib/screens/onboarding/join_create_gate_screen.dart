import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class JoinCreateGateScreen extends StatelessWidget {
  const JoinCreateGateScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Join or Create"),
        backgroundColor: VsColors.cream,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            children: [
              const SizedBox(height: VsDimens.sectionGap),
              VsCard(
                child: Column(
                  children: [
                    Text("Join an existing Dindi", style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(
                      "Enter the 4-digit code provided by your leader.",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "4-Digit Dindi ID",
                        border: OutlineInputBorder(),
                        counterText: "",
                      ),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 4,
                      style: const TextStyle(fontSize: 24, letterSpacing: 8, fontWeight: FontWeight.bold),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(4),
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),
                    const SizedBox(height: 24),
                    VsPrimaryButton(
                      label: "Join",
                      onPressed: () {
                        // Join logic
                        Navigator.pushNamed(context, '/join-confirm');
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: VsDimens.sectionGap),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text("OR", style: TextStyle(color: VsColors.outline, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: VsDimens.sectionGap),
              VsCard(
                child: Column(
                  children: [
                    Text("Create a new Dindi", style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(
                      "Start a new group and invite members.",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, VsDimens.buttonHeight),
                        foregroundColor: VsColors.terracotta,
                        side: const BorderSide(color: VsColors.terracotta, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(VsDimens.buttonHeight / 2),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/create-dindi');
                      },
                      child: const Text("Create New Group", style: TextStyle(fontWeight: FontWeight.bold)),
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
}
