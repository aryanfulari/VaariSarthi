import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../utils/app_theme.dart';
import '../utils/route_stops.dart';

class ReportItemScreen extends StatefulWidget {
  const ReportItemScreen({super.key});

  @override
  State<ReportItemScreen> createState() => _ReportItemScreenState();
}

class _ReportItemScreenState extends State<ReportItemScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedItemType;
  RouteStop _selectedRouteStop = RouteStop.walha;
  String? _selectedTime;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final itemTypeOptions = [
      l10n.itemTypeBag,
      l10n.itemTypeWallet,
      l10n.itemTypePhone,
      l10n.itemTypeJewelry,
      l10n.itemTypeClothing,
      l10n.itemTypeDocument,
      l10n.itemTypeOther,
    ];

    final timeOptions = [
      l10n.timeWithinHour,
      l10n.timeFewHoursAgo,
      l10n.timeTodayMorning,
      l10n.timeYesterday,
      l10n.timeMoreThanDay,
    ];

    _selectedItemType ??= itemTypeOptions[0];
    _selectedTime ??= timeOptions[0];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reportLostItemTitle),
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
              _buildDropdownField(
                label: l10n.itemTypeLabel,
                value: _selectedItemType!,
                items: itemTypeOptions,
                icon: Icons.shopping_bag,
                onChanged: (val) => setState(() => _selectedItemType = val),
              ),
              const SizedBox(height: 20),
              _buildTextField(l10n.itemNameLabel, l10n.itemNameHint),
              const SizedBox(height: 20),
              _buildLargeTextField(
                l10n.distinguishingCharacteristicsLabel,
                l10n.distinguishingCharacteristicsHint,
              ),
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
                l10n.additionalDetailsLabel,
                l10n.additionalDetailsHint,
              ),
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
    IconData? icon,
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
                  child: Row(
                    children: [
                      if (icon != null) ...[
                        Icon(icon, color: AppTheme.primaryColor, size: 20),
                        const SizedBox(width: 8),
                      ],
                      Text(val),
                    ],
                  ),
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
