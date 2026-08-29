import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';

class CreateDindiScreen extends StatefulWidget {
  const CreateDindiScreen({Key? key}) : super(key: key);

  @override
  State<CreateDindiScreen> createState() => _CreateDindiScreenState();
}

class _CreateDindiScreenState extends State<CreateDindiScreen> {
  double _groupSize = 6.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Dindi"),
        backgroundColor: VsColors.cream,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Group Details", style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Dindi Name",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text("Group Size: ${_groupSize.toInt()} members", style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    Slider(
                      value: _groupSize,
                      min: 2,
                      max: 10,
                      divisions: 8,
                      activeColor: VsColors.terracotta,
                      label: _groupSize.toInt().toString(),
                      onChanged: (val) {
                        setState(() { _groupSize = val; });
                      },
                    ),
                    Text(
                      "Small groups stay together. 6–10 people works best.",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: VsColors.inkVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              VsPrimaryButton(
                label: "Generate ID",
                onPressed: () {
                  Navigator.pushNamed(context, '/dindi-id');
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
