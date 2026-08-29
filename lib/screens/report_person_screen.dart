import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/lost_found_item.dart';
import '../models/report_options.dart';
import '../utils/app_theme.dart';
import '../utils/report_id.dart';
import '../utils/route_stops.dart';
import '../widgets/form/labeled_dropdown.dart';
import '../widgets/form/labeled_text_field.dart';
import '../widgets/form/photo_picker_field.dart';
import '../widgets/lost_found_scope.dart';

class ReportPersonScreen extends StatefulWidget {
  final PhotoPicker photoPicker;

  const ReportPersonScreen({
    super.key,
    this.photoPicker = const DefaultPhotoPicker(),
  });

  @override
  State<ReportPersonScreen> createState() => _ReportPersonScreenState();
}

class _ReportPersonScreenState extends State<ReportPersonScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _photoPath;
  final TextEditingController _nameController = TextEditingController();
  AgeBand? _selectedAgeBand;
  Gender? _selectedGender = Gender.preferNotToSay;
  final TextEditingController _clothingController = TextEditingController();
  RouteStop? _selectedRouteStop;
  final TextEditingController _landmarkController = TextEditingController();
  TimeBucket? _selectedTimeBucket;
  final TextEditingController _additionalDetailsController =
      TextEditingController();
  final TextEditingController _reporterNameController =
      TextEditingController();
  final TextEditingController _reporterPhoneController =
      TextEditingController();

  bool _isSubmitting = false;
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_checkFormValidity);
    _clothingController.addListener(_checkFormValidity);
    _reporterNameController.addListener(_checkFormValidity);
    _reporterPhoneController.addListener(_checkFormValidity);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _clothingController.dispose();
    _landmarkController.dispose();
    _additionalDetailsController.dispose();
    _reporterNameController.dispose();
    _reporterPhoneController.dispose();
    super.dispose();
  }

  bool _isPhoneValid(String phone) {
    final cleanPhone = phone.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');
    return cleanPhone.length >= 10 && RegExp(r'^[0-9]+$').hasMatch(cleanPhone);
  }

  void _checkFormValidity() {
    final nameValid = _nameController.text.trim().isNotEmpty;
    final ageValid = _selectedAgeBand != null;
    final genderValid = _selectedGender != null;
    final clothingValid = _clothingController.text.trim().isNotEmpty;
    final locationValid = _selectedRouteStop != null;
    final timeValid = _selectedTimeBucket != null;
    final reporterNameValid = _reporterNameController.text.trim().isNotEmpty;
    final reporterPhoneValid =
        _isPhoneValid(_reporterPhoneController.text.trim());

    final isValid = nameValid &&
        ageValid &&
        genderValid &&
        clothingValid &&
        locationValid &&
        timeValid &&
        reporterNameValid &&
        reporterPhoneValid;

    if (_isFormValid != isValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }

  Future<void> _submitReport() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final repo = LostFoundScope.maybeOf(context);
    if (repo == null) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorGeneric),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final name = _nameController.text.trim();
      final clothing = _clothingController.text.trim();
      final additional = _additionalDetailsController.text.trim();
      final description =
          additional.isNotEmpty ? '$clothing\n\n$additional' : clothing;

      final now = DateTime.now();
      final approximateTime =
          resolveApproximateTime(_selectedTimeBucket!, now);

      final report = LostFoundReport(
        id: newReportId(),
        type: ReportType.lostPerson,
        status: ReportStatus.open,
        title: name,
        description: description,
        routeStop: _selectedRouteStop!,
        locationNote: _landmarkController.text.trim().isNotEmpty
            ? _landmarkController.text.trim()
            : null,
        approximateTime: approximateTime,
        createdAt: now,
        updatedAt: now,
        photoPath: _photoPath,
        reporterName: _reporterNameController.text.trim(),
        reporterContact: _reporterPhoneController.text.trim(),
        approxAgeBand: _selectedAgeBand!.name,
        gender: _selectedGender?.name,
        itemCategory: null,
      );

      await repo.addReport(report);

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.reportSubmittedSuccessfully),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorGeneric),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(l10n.reportLostPersonTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Photo Picker
              PhotoPickerField(
                photoPath: _photoPath,
                photoPicker: widget.photoPicker,
                onPhotoChanged: (path) {
                  setState(() {
                    _photoPath = path;
                  });
                },
              ),
              const SizedBox(height: 24),

              // Missing Person's Name
              LabeledTextField(
                label: l10n.personNameLabel,
                hintText: l10n.personNameHint,
                controller: _nameController,
                isRequired: true,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.validationNameRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Approximate Age
              LabeledDropdown<AgeBand>(
                label: l10n.approxAgeLabel,
                hintText: l10n.selectAgeBand,
                value: _selectedAgeBand,
                items: AgeBand.values,
                itemLabelBuilder: (band) => ageBandLabel(l10n, band),
                isRequired: true,
                onChanged: (band) {
                  setState(() {
                    _selectedAgeBand = band;
                  });
                  _checkFormValidity();
                },
                validator: (val) {
                  if (val == null) {
                    return l10n.validationAgeRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Gender
              LabeledDropdown<Gender>(
                label: l10n.genderLabel,
                hintText: l10n.selectGender,
                value: _selectedGender,
                items: Gender.values,
                itemLabelBuilder: (gender) => genderLabel(l10n, gender),
                isRequired: true,
                onChanged: (gender) {
                  setState(() {
                    _selectedGender = gender;
                  });
                  _checkFormValidity();
                },
                validator: (val) {
                  if (val == null) {
                    return l10n.validationGenderRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Clothing / Physical Description
              LabeledTextField(
                label: l10n.clothingDescriptionLabel,
                hintText: l10n.clothingDescriptionHint,
                controller: _clothingController,
                isMultiline: true,
                minLines: 3,
                maxLines: 5,
                isRequired: true,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.validationDescriptionRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Last Seen Near
              LabeledDropdown<RouteStop>(
                label: l10n.lastSeenNearLabel,
                hintText: l10n.selectLocation,
                value: _selectedRouteStop,
                items: RouteStop.values,
                itemLabelBuilder: (stop) => routeStopLabel(l10n, stop),
                isRequired: true,
                onChanged: (stop) {
                  setState(() {
                    _selectedRouteStop = stop;
                  });
                  _checkFormValidity();
                },
                validator: (val) {
                  if (val == null) {
                    return l10n.validationLocationRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Landmark / Note
              LabeledTextField(
                label: l10n.landmarkLabel,
                hintText: l10n.landmarkHint,
                controller: _landmarkController,
                isRequired: false,
              ),
              const SizedBox(height: 16),

              // Approximately When
              LabeledDropdown<TimeBucket>(
                label: l10n.approxWhenLabel,
                hintText: l10n.selectTimeBucket,
                value: _selectedTimeBucket,
                items: TimeBucket.values,
                itemLabelBuilder: (bucket) => timeBucketLabel(l10n, bucket),
                isRequired: true,
                onChanged: (bucket) {
                  setState(() {
                    _selectedTimeBucket = bucket;
                  });
                  _checkFormValidity();
                },
                validator: (val) {
                  if (val == null) {
                    return l10n.validationTimeRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Additional Details
              LabeledTextField(
                label: l10n.additionalDetailsLabel,
                hintText: l10n.additionalDetailsHint,
                controller: _additionalDetailsController,
                isMultiline: true,
                minLines: 2,
                maxLines: 4,
                isRequired: false,
              ),
              const SizedBox(height: 24),

              // Contact Information Section Header
              Text(
                l10n.contactInformation,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Your Name
              LabeledTextField(
                label: l10n.yourNameLabel,
                hintText: l10n.yourNameHint,
                controller: _reporterNameController,
                isRequired: true,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.validationReporterNameRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Your Contact Number
              LabeledTextField(
                label: l10n.yourContactLabel,
                hintText: l10n.yourContactHint,
                controller: _reporterPhoneController,
                keyboardType: TextInputType.phone,
                isRequired: true,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return l10n.validationReporterContactRequired;
                  }
                  if (!_isPhoneValid(val.trim())) {
                    return l10n.validationReporterContactInvalid;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Submit Button
              ElevatedButton(
                onPressed: (_isFormValid && !_isSubmitting)
                    ? _submitReport
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey[300],
                  disabledForegroundColor: Colors.grey[500],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: _isFormValid ? 2 : 0,
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        l10n.submitReport,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
