import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/warkari.dart';
import '../../providers/group_provider.dart';
import '../../widgets/vs_button.dart';
import '../../widgets/vs_card.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({super.key});

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String? _phone;
  String? _photoPath;
  int _age = 50;
  Gender _gender = Gender.male;
  DeviceType _deviceType = DeviceType.keypad;
  String? _bloodGroup;

  bool _hasConditions = false;
  String? _conditionDetail;
  bool _hasAllergies = false;
  String? _allergyDetail;
  String? _medications;
  String? _emergencyContact;

  final List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Group Member'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.ink,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(VsDimens.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'New Member Profile',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: VsColors.ink,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Only shared with your group leader and with responders during an emergency.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: VsColors.rustLabel,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: VsDimens.sectionGap),

              // Basic Info Section
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Personal Information',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: VsColors.terracotta,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    Center(
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: VsColors.goldContainer,
                            backgroundImage: _photoPath == null
                                ? null
                                : FileImage(File(_photoPath!)),
                            child: _photoPath == null
                                ? const Icon(Icons.person, size: 34)
                                : null,
                          ),
                          TextButton.icon(
                            icon: const Icon(Icons.add_a_photo),
                            label: const Text('Add photo (optional)'),
                            onPressed: () async {
                              final photo = await ImagePicker().pickImage(
                                  source: ImageSource.gallery,
                                  imageQuality: 75);
                              if (photo != null && mounted)
                                setState(() => _photoPath = photo.path);
                            },
                          ),
                        ],
                      ),
                    ),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Name',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a name';
                        }
                        return null;
                      },
                      onSaved: (value) => _name = value!.trim(),
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Phone Number (Optional)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                        helperText:
                            'Required for keypad phones to receive SMS alerts',
                      ),
                      keyboardType: TextInputType.phone,
                      onSaved: (value) {
                        if (value != null && value.trim().isNotEmpty) {
                          _phone = value.trim();
                        }
                      },
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              labelText: 'Age',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            initialValue: '50',
                            validator: (value) {
                              if (value == null ||
                                  int.tryParse(value) == null) {
                                return 'Enter a valid age';
                              }
                              return null;
                            },
                            onSaved: (value) => _age = int.parse(value!),
                          ),
                        ),
                        const SizedBox(width: VsDimens.elementGap),
                        Expanded(
                          child: DropdownButtonFormField<Gender>(
                            decoration: const InputDecoration(
                              labelText: 'Gender',
                              border: OutlineInputBorder(),
                            ),
                            value: _gender,
                            items: Gender.values.map((g) {
                              return DropdownMenuItem(
                                value: g,
                                child: Text(g.name.toUpperCase()),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _gender = val;
                                });
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    DropdownButtonFormField<DeviceType>(
                      decoration: const InputDecoration(
                        labelText: 'Device Type',
                        border: OutlineInputBorder(),
                      ),
                      value: _deviceType,
                      items: DeviceType.values.map((d) {
                        return DropdownMenuItem(
                          value: d,
                          child: Text(d.name.toUpperCase()),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _deviceType = val;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: VsDimens.elementGap),

              // Medical Profile Section
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Medical Profile',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: VsColors.terracotta,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Blood Group',
                        border: OutlineInputBorder(),
                      ),
                      value: _bloodGroup,
                      items: _bloodGroups.map((bg) {
                        return DropdownMenuItem(
                          value: bg,
                          child: Text(bg),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          _bloodGroup = val;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Please select a blood group';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    SwitchListTile(
                      title: const Text('Medical Conditions?'),
                      subtitle: const Text(
                          'Diabetes, Blood Pressure, Heart Problems, etc.'),
                      value: _hasConditions,
                      activeColor: VsColors.terracotta,
                      onChanged: (val) {
                        setState(() {
                          _hasConditions = val;
                        });
                      },
                    ),
                    if (_hasConditions) ...[
                      const SizedBox(height: 8),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Condition Details',
                          border: OutlineInputBorder(),
                          hintText: 'Please specify the conditions...',
                        ),
                        maxLines: 2,
                        validator: (value) {
                          if (_hasConditions &&
                              (value == null || value.trim().isEmpty)) {
                            return 'Please enter condition details';
                          }
                          return null;
                        },
                        onSaved: (value) => _conditionDetail = value?.trim(),
                      ),
                    ],
                    const SizedBox(height: VsDimens.elementGap),
                    SwitchListTile(
                      title: const Text('Allergies?'),
                      subtitle: const Text('Food, Drug, Dust allergies, etc.'),
                      value: _hasAllergies,
                      activeColor: VsColors.terracotta,
                      onChanged: (val) {
                        setState(() {
                          _hasAllergies = val;
                        });
                      },
                    ),
                    if (_hasAllergies) ...[
                      const SizedBox(height: 8),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Allergy Details',
                          border: OutlineInputBorder(),
                          hintText: 'Please specify the allergies...',
                        ),
                        maxLines: 2,
                        validator: (value) {
                          if (_hasAllergies &&
                              (value == null || value.trim().isEmpty)) {
                            return 'Please enter allergy details';
                          }
                          return null;
                        },
                        onSaved: (value) => _allergyDetail = value?.trim(),
                      ),
                    ],
                    const SizedBox(height: VsDimens.elementGap),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Current Medications',
                        border: OutlineInputBorder(),
                        hintText: 'e.g. Metformin 500mg, Amlodipine 5mg',
                      ),
                      onSaved: (value) => _medications = value?.trim(),
                    ),
                    const SizedBox(height: VsDimens.elementGap),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Emergency Contact Phone',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.contact_phone),
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter an emergency contact';
                        }
                        return null;
                      },
                      onSaved: (value) => _emergencyContact = value?.trim(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: VsDimens.sectionGap),

              if (groupProvider.isLoading)
                const Center(
                    child:
                        CircularProgressIndicator(color: VsColors.terracotta))
              else
                VsPrimaryButton(
                  text: 'Add Member',
                  icon: Icons.person_add,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      final medical = MedicalProfile(
                        bloodGroup: _bloodGroup,
                        hasConditions: _hasConditions,
                        conditionDetail:
                            _hasConditions ? _conditionDetail : null,
                        hasAllergies: _hasAllergies,
                        allergyDetail: _hasAllergies ? _allergyDetail : null,
                        medications: _medications,
                        emergencyContact: _emergencyContact,
                      );

                      try {
                        await groupProvider.addMemberManually(
                          name: _name,
                          phone: _phone,
                          age: _age,
                          gender: _gender,
                          deviceType: _deviceType,
                          medical: medical,
                          photoPath: _photoPath,
                        );

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Member added successfully!')),
                          );
                          Navigator.pop(context);
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: ${e.toString()}')),
                          );
                        }
                      }
                    }
                  },
                ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
