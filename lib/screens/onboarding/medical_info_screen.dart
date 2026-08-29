import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class MedicalInfoScreen extends StatefulWidget {
  const MedicalInfoScreen({Key? key}) : super(key: key);

  @override
  State<MedicalInfoScreen> createState() => _MedicalInfoScreenState();
}

class _MedicalInfoScreenState extends State<MedicalInfoScreen> {
  bool hasConditions = false;
  bool hasAllergies = false;

  final bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
  String? selectedBloodGroup;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medical Profile"),
        backgroundColor: VsColors.cream,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Only shared with your group leader and with responders during an emergency.",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: VsColors.inkVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
              // TODO: Add Marathi translation string when l10n is ready
              // "केवळ तुमच्या गटप्रमुखांसोबत आणि आणीबाणीच्या वेळी मदतकर्त्यांसोबत शेअर केले जाईल."
              const SizedBox(height: VsDimens.sectionGap),
              
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Basic Details", style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: VsDimens.elementGap),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(labelText: "Age", border: OutlineInputBorder()),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            decoration: const InputDecoration(labelText: "Gender", border: OutlineInputBorder()),
                            items: const [
                              DropdownMenuItem(value: 'male', child: Text("Male")),
                              DropdownMenuItem(value: 'female', child: Text("Female")),
                              DropdownMenuItem(value: 'other', child: Text("Other")),
                            ],
                            onChanged: (val) {},
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    Text("Blood Group", style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: bloodGroups.map((bg) => ChoiceChip(
                        label: Text(bg),
                        selected: selectedBloodGroup == bg,
                        selectedColor: VsColors.greenContainer,
                        onSelected: (selected) {
                          setState(() { selectedBloodGroup = selected ? bg : null; });
                        },
                      )).toList(),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: VsDimens.sectionGap),
              
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Health Conditions", style: Theme.of(context).textTheme.titleMedium),
                    SwitchListTile(
                      title: const Text("Medical conditions?"),
                      value: hasConditions,
                      onChanged: (val) => setState(() => hasConditions = val),
                      contentPadding: EdgeInsets.zero,
                      activeColor: VsColors.terracotta,
                    ),
                    if (hasConditions) ...[
                      TextFormField(
                        decoration: const InputDecoration(labelText: "Condition Detail", border: OutlineInputBorder()),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: const InputDecoration(labelText: "Medications", border: OutlineInputBorder()),
                      ),
                    ],
                    
                    const Divider(height: 32),
                    
                    SwitchListTile(
                      title: const Text("Allergies?"),
                      value: hasAllergies,
                      onChanged: (val) => setState(() => hasAllergies = val),
                      contentPadding: EdgeInsets.zero,
                      activeColor: VsColors.terracotta,
                    ),
                    if (hasAllergies) ...[
                      TextFormField(
                        decoration: const InputDecoration(labelText: "Allergy Detail", border: OutlineInputBorder()),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: VsDimens.sectionGap),
              
              VsCard(
                child: TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Emergency Contact (Phone)", 
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ),

              const SizedBox(height: VsDimens.sectionGap),
              
              VsPrimaryButton(
                label: "Save Profile",
                onPressed: () {
                  Navigator.pushNamed(context, '/group-gate');
                },
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
