import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class SosPickerScreen extends StatefulWidget {
  const SosPickerScreen({Key? key}) : super(key: key);

  @override
  State<SosPickerScreen> createState() => _SosPickerScreenState();
}

class _SosPickerScreenState extends State<SosPickerScreen> {
  String? selectedMember;

  final members = [
    {"id": "1", "name": "Ramdas More", "age": 42},
    {"id": "2", "name": "Ganesh Kadam", "age": 67},
    {"id": "3", "name": "Sita Tai", "age": 55},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency"),
        backgroundColor: VsColors.emergencyRed,
        elevation: 0,
        foregroundColor: VsColors.surfaceWhite,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: VsColors.emergencyRed,
              padding: const EdgeInsets.fromLTRB(VsDimens.screenPadding, 0, VsDimens.screenPadding, 24),
              child: Text(
                "Who needs help?",
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: VsColors.surfaceWhite),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(VsDimens.screenPadding),
                itemCount: members.length,
                itemBuilder: (context, index) {
                  final member = members[index];
                  final isSelected = selectedMember == member['id'];
                  
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: VsCard(
                      padding: EdgeInsets.zero,
                      child: InkWell(
                        onTap: () => setState(() => selectedMember = member['id'] as String),
                        borderRadius: BorderRadius.circular(VsDimens.cardRadius),
                        child: Container(
                          height: 80, // 56px rows requested, but with padding 80 is good
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isSelected ? VsColors.emergencyRed : Colors.transparent,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(VsDimens.cardRadius),
                          ),
                          child: Center(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: VsColors.goldContainer,
                                child: Text((member['name'] as String)[0], style: const TextStyle(color: VsColors.alertGold)),
                              ),
                              title: Text(member['name'] as String, style: Theme.of(context).textTheme.titleMedium),
                              subtitle: Text("Age: ${member['age']}"),
                              trailing: isSelected 
                                ? const Icon(Icons.check_circle, color: VsColors.emergencyRed)
                                : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(VsDimens.screenPadding),
              child: VsPrimaryButton(
                label: "Next",
                onPressed: selectedMember == null ? () {} : () {
                  Navigator.pushNamed(context, '/sos-profile');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
