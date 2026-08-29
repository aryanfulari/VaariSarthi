import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../utils/app_theme.dart';
import '../utils/route_stops.dart';

class ReportPersonScreen extends StatefulWidget {
  const ReportPersonScreen({super.key});

  @override
  State<ReportPersonScreen> createState() => _ReportPersonScreenState();
}

class _ReportPersonScreenState extends State<ReportPersonScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedAgeBand;
  String? _selectedGender;
  RouteStop _selectedRouteStop = RouteStop.walha;
  String? _selectedTime;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final ageOptions = [
      l10n.ageChild,
      l10n.ageTeen,
      l10n.ageAdult,
      l10n.ageMiddleAged,
      l10n.ageElderly,
    ];

    final genderOptions = [
      l10n.genderMale,
      l10n.genderFemale,
      l10n.genderOther,
      l10n.genderPreferNotToSay,
    ];

    final timeOptions = [
      l10n.timeWithinHour,
      l10n.timeFewHoursAgo,
      l10n.timeTodayMorning,
      l10n.timeYesterday,
      l10n.timeMoreThanDay,
    ];

    _selectedAgeBand ??= ageOptions[2];
    _selectedGender ??= genderOptions[3];
    _selectedTime ??= timeOptions[0];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reportLostPersonTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPhotoUpload(l10n),
              const SizedBox(height: 24),
              _buildTextField(l10n.personNameLabel, l10n.personNameHint),
              const SizedBox(height: 20),
              _buildDropdownField(
                label: l10n.approxAgeLabel,
                value: _selectedAgeBand!,
                items: ageOptions,
                onChanged: (val) => setState(() => _selectedAgeBand = val),
              ),
              const SizedBox(height: 20),
              _buildDropdownField(
                label: l10n.genderLabel,
                value: _selectedGender!,
                items: genderOptions,
                onChanged: (val) => setState(() => _selectedGender = val),
              ),
              const SizedBox(height: 20),
              _buildLargeTextField(
                  l10n.clothingDescriptionLabel, l10n.clothingDescriptionHint),
              const SizedBox(height: 20),
              _buildRouteStopDropdown(l10n),
              const SizedBox(height: 20),
              _buildDropdownField(
                label: l10n.approxWhenLabel,
                value: _selectedTime!,
                items: timeOptions,
                onChanged: (val) => setState(() => _selectedTime = val),
              ),
              const SizedBox(height: 20),
              _buildLargeTextField(
                  l10n.additionalDetailsLabel, l10n.additionalDetailsHint),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(l10n.reportSubmittedSuccessfully)),
                    );
                    Navigator.pop(context);
                  }
                },
                child: Text(l10n.submitReport),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoUpload(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.addPhotoOptional,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDEBD0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.camera_alt,
                    color: AppTheme.primaryColor),
              ),
              const SizedBox(width: 16),
              Text(
                l10n.addPhotoOptional,
                style: const TextStyle(
                    color: AppTheme.primaryColor, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[200]!)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[200]!)),
          ),
        ),
      ],
    );
  }

  Widget _buildLargeTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextFormField(
          maxLines: 4,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[200]!)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[200]!)),
          ),
        ),
      ],
    );
  }

  Widget _buildRouteStopDropdown(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.lastSeenNearLabel,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<RouteStop>(
              isExpanded: true,
              value: _selectedRouteStop,
              items: RouteStop.values.map((RouteStop stop) {
                return DropdownMenuItem<RouteStop>(
                  value: stop,
                  child: Text(routeStopLabel(l10n, stop)),
                );
              }).toList(),
              onChanged: (RouteStop? stop) {
                if (stop != null) {
                  setState(() => _selectedRouteStop = stop);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final validValue = items.contains(value) ? value : items.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: validValue,
              items: items.map((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
