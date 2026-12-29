/// SCR-06 New Report (MK-03, MK-04, MK-09): one scrolling form with photos,
/// the AI suggestion or manual category, location, public street or area,
/// description and the public notice (FR-09 to FR-32, FR-68, FR-69).
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/photo_metadata.dart';
import '../../data/report_gateway.dart';
import '../../data/report_repository.dart';
import '../../data/seed_data.dart';
import '../../data/location_service.dart';
import '../../domain/models.dart';
import '../../domain/rules.dart';
import '../../domain/service_area.dart';
import '../../l10n/strings.dart';
import '../../state/app_state.dart';
import '../../state/new_report_controller.dart';
import '../theme.dart';
import '../widgets.dart';
import 'duplicate_review_screen.dart';
import 'new_report_parts.dart';
import 'set_location_screen.dart';

/// The New Report form. With [editing] it corrects that report instead of
/// sending a new one (FR-39).
class NewReportScreen extends StatefulWidget {
  const NewReportScreen({super.key, this.editing});

  final Report? editing;

  @override
  State<NewReportScreen> createState() => _NewReportScreenState();
}

class _NewReportScreenState extends State<NewReportScreen> {
  late final NewReportController _form;
  final _street = TextEditingController();
  final _description = TextEditingController();
  bool _locating = false;

  /// Text key of the reason why the last position could not be used.
  String? _locationProblem;
  bool _submitting = false;

  /// The Resident confirmed leaving with unsent content (AC-13.5).
  bool _discard = false;

  /// The Resident already answered the duplicate question for this form.
  String? _duplicateAskedFor;

  @override
  void initState() {
    super.initState();
    final state = AppScope.read(context);
    _form = NewReportController(
      ai: state.ai,
      // Editing never sends a photo to the AI: the category is chosen already.
      aiAllowed: () =>
          !_isEditing && state.aiEnabled && state.aiExplanationAccepted,
      original: widget.editing,
    )..addListener(_syncStreet);
    _street.text = _form.streetOrArea;
    _description.text = _form.description;
  }

  bool get _isEditing => widget.editing != null;

  void _syncStreet() {
    if (_street.text != _form.streetOrArea) _street.text = _form.streetOrArea;
  }

  @override
  void dispose() {
    _form.dispose();
    _street.dispose();
    _description.dispose();
    super.dispose();
  }

  /// FR-23: the explanation comes before the first analysis.
  Future<void> _addPhoto({int? replaceIndex}) async {
    final state = AppScope.read(context);
    final photo = await pickReportPhoto(context);
    if (photo == null || !mounted) return;
    final isFirst = replaceIndex == 0 || _form.photos.isEmpty;
    if (isFirst &&
        !_isEditing &&
        state.aiEnabled &&
        !state.aiExplanationAccepted) {
      final accepted = await Navigator.of(context).push<bool>(
        MaterialPageRoute(builder: (_) => const AiExplanationScreen()),
      );
      if (!mounted) return;
      state.answerAiExplanation(accepted: accepted ?? false);
    }
    if (replaceIndex == null) {
      _form.addPhoto(photo);
    } else {
      _form.replacePhoto(replaceIndex, photo);
    }
  }

  Future<void> _photoActions(int index) async {
    final s = AppScope.read(context).strings;
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.swap_horiz),
              title: Text(s.t('new.replace')),
              onTap: () => Navigator.pop(context, 'replace'),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(s.t('new.remove')),
              onTap: () => Navigator.pop(context, 'remove'),
            ),
          ],
        ),
      ),
    );
    if (action == 'remove') _form.removePhoto(index);
    if (action == 'replace') await _addPhoto(replaceIndex: index);
  }

  /// FR-14: asks for the position only now, on the Resident's request. Every
  /// failure says why and leaves the rest of the form as it was.
  Future<void> _useCurrentLocation() async {
    setState(() {
      _locating = true;
      _locationProblem = null;
    });
    final found = await AppScope.read(context).location.current();
    if (!mounted) return;
    final coordinates = found.coordinates;
    final served =
        coordinates != null &&
        isServedPosition(found.latitude!, found.longitude!);
    setState(() {
      _locating = false;
      _locationProblem = switch (found.problem) {
        LocationProblem.denied => 'new.locationDenied',
        LocationProblem.unavailable => 'new.locationUnavailable',
        null => served ? null : 'new.locationOutside',
      };
    });
    if (served) _form.useDetectedPosition(coordinates, found.street);
  }

  /// SCR-08: a pin on the map (FR-21), a typed location (FR-15) or both.
  Future<void> _setLocation({required bool typeFirst}) async {
    final choice = await Navigator.of(context).push<LocationChoice>(
      MaterialPageRoute(
        builder: (_) => SetLocationScreen(
          text: _form.typedLocation,
          coordinates: _form.coordinates,
          typeFirst: typeFirst,
        ),
      ),
    );
    if (choice == null || !mounted) return;
    setState(() => _locationProblem = null);
    _form.setLocation(text: choice.text, coordinates: choice.coordinates);
  }

  /// Shows possible duplicates once per form. False means the Resident
  /// left the review without choosing, so nothing is sent.
  Future<bool> _askAboutDuplicates(AppState state, AppUser user) async {
    final category = _form.category;
    final key = '${category?.name}|${_form.streetOrArea.trim()}';
    if (_duplicateAskedFor == key || category == null) return true;
    List<DuplicateCandidate> found;
    try {
      found = await state.gateway.possibleDuplicates(
        user,
        category: category,
        streetOrArea: _form.streetOrArea,
      );
    } on GatewayOfflineException {
      return true; // the hint is optional; submitting still works
    } on RepoException {
      return true;
    }
    // The Resident left the form or switched account meanwhile: send nothing.
    if (!mounted || state.user?.id != user.id) return false;
    if (found.isEmpty) return true;
    final choice = await Navigator.of(context).push(
      MaterialPageRoute<DuplicateChoice>(
        builder: (_) => DuplicateReviewScreen(candidates: found),
      ),
    );
    if (choice == null) return false;
    _duplicateAskedFor = key;
    _form.setDuplicateOf(choice.joinId);
    return true;
  }

  /// AC-13.5 (DP-06): leaving with unsent content says it will be lost and
  /// lets the Resident stay.
  Future<void> _confirmLeave() async {
    final s = AppScope.read(context).strings;
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(s.t(_isEditing ? 'edit.leaveTitle' : 'new.leaveTitle')),
        content: Text(s.t('new.leaveBody')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(s.t('new.leaveStay')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(s.t('new.leaveDiscard')),
          ),
        ],
      ),
    );
    if (leave != true || !mounted) return;
    setState(() => _discard = true);
    Navigator.of(context).pop();
  }

  Future<void> _submit() async {
    if (_submitting) return; // FR-19: a second press does nothing
    if (!_form.validate()) return;
    final state = AppScope.read(context);
    final user = state.user;
    if (user == null) return;
    setState(() => _submitting = true);
    try {
      if (!await _askAboutDuplicates(state, user)) return;
      if (!mounted || state.user?.id != user.id) return;
      // The same submission id on every retry: never two reports (FR-19).
      final report = await state.gateway.submit(user, _form.toDraft());
      state.markCreated(report);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ReportSubmittedScreen(reportId: report.id),
        ),
      );
    } on RepoException {
      if (mounted) showMessage(context, state.strings.t('common.notAllowed'));
    } on GatewayOfflineException {
      // FR-20: the entries stay in the form; Submit sends the same again.
      if (mounted) showMessage(context, state.strings.t('new.unconfirmed'));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  /// FR-39: saves the corrections. Refused when the review started in the
  /// meantime: the Resident is told and sees the report as it is now.
  Future<void> _save(Report report) async {
    if (_submitting || !_form.validate()) return;
    final state = AppScope.read(context);
    final user = state.user;
    if (user == null) return;
    if (!_form.hasUnsentContent) return _close(null);
    setState(() => _submitting = true);
    try {
      await state.gateway.edit(user, report.id, _form.toDraft());
      if (mounted) _close(state.strings.t('edit.saved'));
    } on RepoException catch (e) {
      final started = e.error == RepoError.invalidTransition;
      unawaited(state.gateway.refresh());
      if (!mounted) return;
      if (started) return _close(state.strings.t('edit.tooLate'));
      showMessage(context, state.strings.t('common.notAllowed'));
    } on GatewayOfflineException {
      // The server may have saved it; saving the same again is harmless.
      if (mounted) showMessage(context, state.strings.t('edit.unconfirmed'));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _close(String? message) {
    if (message != null) showMessage(context, message);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    final editing = widget.editing;
    return ListenableBuilder(
      listenable: _form,
      builder: (context, _) => PopScope(
        canPop: _discard || !_form.hasUnsentContent,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _confirmLeave();
        },
        child: PageShell(
          title: s.t(_isEditing ? 'edit.title' : 'new.title'),
          children: [
            _photosSection(s),
            _categorySection(s),
            _locationSection(s),
            _streetSection(s),
            _descriptionSection(s),
            const SizedBox(height: 8),
            InfoBox(text: s.t('new.public'), icon: Icons.public),
            if (editing == null)
              PrimaryButton(
                label: s.t('new.submit'),
                icon: Icons.send,
                onPressed: _submitting ? null : _submit,
              )
            else
              PrimaryButton(
                label: s.t('edit.save'),
                icon: Icons.check,
                onPressed: _submitting ? null : () => _save(editing),
              ),
          ],
        ),
      ),
    );
  }

  Widget _error(DraftField field, String text) =>
      _form.errors.contains(field) ? FieldError(text) : const SizedBox.shrink();

  Widget _photosSection(Strings s) {
    final photos = _form.photos;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(s.t('new.photos', {'n': photos.length})),
        Row(
          children: [
            for (var i = 0; i < maxPhotos; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: i < photos.length
                        ? InkWell(
                            onTap: () => _photoActions(i),
                            child: LayoutBuilder(
                              builder: (context, c) =>
                                  PhotoTile(photo: photos[i], size: c.maxWidth),
                            ),
                          )
                        : AddPhotoSlot(
                            label: s.t('new.addPhoto'),
                            showLabel: i == photos.length,
                            onTap: _form.canAddPhoto ? _addPhoto : null,
                          ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          s.t('new.photoHelp'),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        _error(DraftField.photo, s.t('new.missPhoto')),
      ],
    );
  }

  Widget _categorySection(Strings s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(s.t('new.category')),
        if (!_isEditing) AiPanel(form: _form),
        DropdownButtonFormField<ReportCategory>(
          key: ValueKey(_form.category),
          initialValue: _form.category,
          isExpanded: true,
          hint: Text(s.t('new.chooseCategory')),
          items: [
            for (final c in ReportCategory.values)
              DropdownMenuItem(
                value: c,
                child: Row(
                  children: [
                    Icon(categoryIcon(c), size: 20, color: Palette.blue),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        s.category(c),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          onChanged: (c) {
            if (c != null) _form.selectCategory(c);
          },
        ),
        _error(DraftField.category, s.t('new.missCategory')),
      ],
    );
  }

  Widget _locationSection(Strings s) {
    final hasPosition = _form.coordinates != null;
    final typed = _form.typedLocation;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(s.t('new.location')),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_locating)
                Row(
                  children: [
                    const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(s.t('new.locating'))),
                  ],
                )
              else if (hasPosition)
                Row(
                  children: [
                    Icon(
                      _form.positionFromMap
                          ? Icons.location_on
                          : Icons.my_location,
                      color: Palette.blue,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.t(
                          _form.positionFromMap ? 'new.pinned' : 'new.detected',
                        ),
                      ),
                    ),
                  ],
                ),
              if (typed != null && hasText(typed))
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 6),
                  child: Text(s.t('new.typed', {'text': userText(typed)})),
                ),
              if (_locationProblem case final key?) FieldError(s.t(key)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (!hasPosition)
                    SecondaryButton(
                      compact: true,
                      icon: Icons.my_location,
                      label: s.t('new.useCurrent'),
                      onPressed: _locating ? null : _useCurrentLocation,
                    )
                  else
                    SecondaryButton(
                      compact: true,
                      icon: Icons.location_off_outlined,
                      label: s.t(
                        _form.positionFromMap
                            ? 'pin.remove'
                            : 'new.removePosition',
                      ),
                      onPressed: _form.clearDetectedPosition,
                    ),
                  SecondaryButton(
                    compact: true,
                    icon: Icons.map_outlined,
                    label: s.t('new.onMap'),
                    onPressed: () => _setLocation(typeFirst: false),
                  ),
                  SecondaryButton(
                    compact: true,
                    icon: Icons.edit_location_alt_outlined,
                    label: s.t('new.enterManually'),
                    onPressed: () => _setLocation(typeFirst: true),
                  ),
                ],
              ),
            ],
          ),
        ),
        _error(DraftField.location, s.t('new.missLocation')),
      ],
    );
  }

  Widget _streetSection(Strings s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(s.t('new.street')),
        TextField(
          controller: _street,
          onChanged: _form.setStreetOrArea,
          maxLength: maxStreetLength,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.signpost_outlined),
            helperText: _form.streetFromPosition
                ? s.t('new.streetHintAuto')
                : s.t('new.streetHint'),
            helperMaxLines: 2,
          ),
        ),
        _error(DraftField.streetOrArea, s.t('new.missStreet')),
      ],
    );
  }

  Widget _descriptionSection(Strings s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(s.t('new.description')),
        TextField(
          controller: _description,
          onChanged: _form.setDescription,
          maxLength: maxTextLength, // FR-16: extra characters are not accepted
          maxLines: 4,
          minLines: 3,
          buildCounter: (
            _, {
            required currentLength,
            required isFocused,
            maxLength,
          }) => Text(s.t('common.counter', {'n': currentLength})),
          decoration: InputDecoration(hintText: s.t('new.descriptionHint')),
        ),
        _error(DraftField.description, s.t('new.missDescription')),
      ],
    );
  }
}

/// The error codes `image_picker` reports when the device refused camera or
/// photo library access.
const Set<String> _permissionErrorCodes = {
  'camera_access_denied',
  'camera_access_restricted',
  'photo_access_denied',
  'photo_access_restricted',
};

/// FR-11, AC-08.1: true when [error] means access was refused, as opposed to
/// a photo that could not be read or sent.
bool isPhotoPermissionDenied(Object error) =>
    error is PlatformException && _permissionErrorCodes.contains(error.code);

const double _maxPhotoSide = 1600; // keeps uploads small (NFR-P7)
const int _photoQuality = 80;

/// Camera, photo library (with the demo server) or a sample photo.
Future<ReportPhoto?> pickReportPhoto(BuildContext context) async {
  final state = AppScope.read(context);
  final choice = await _choosePhotoSource(context, state);
  if (choice is ReportPhoto) return choice;
  if (choice is! ImageSource || !context.mounted) return null;
  return _pickAndUpload(context, state, choice);
}

/// FR-10 to FR-12: take or choose a real photo and upload it. A photo that
/// cannot be read or sent is reported, never silently dropped.
Future<ReportPhoto?> _pickAndUpload(
  BuildContext context,
  AppState state,
  ImageSource source,
) async {
  final s = state.strings;
  try {
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: _maxPhotoSide,
      maxHeight: _maxPhotoSide,
      imageQuality: _photoQuality,
    );
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    final type = photoTypeOf(bytes) ?? file.mimeType ?? 'image/jpeg';
    return await state.gateway.uploadPhoto(bytes, type);
  } on GatewayOfflineException {
    if (context.mounted) showMessage(context, s.t('common.offline'));
  } on Exception catch (e) {
    debugPrint('Photo not added: $e');
    if (context.mounted) {
      final key = isPhotoPermissionDenied(e)
          ? 'new.photoPermission'
          : 'new.photoFailed';
      showMessage(context, s.t(key));
    }
  }
  return null;
}

/// Returns a sample [ReportPhoto] or an [ImageSource] for a real photo.
Future<Object?> _choosePhotoSource(BuildContext context, AppState state) {
  final s = state.strings;
  return showModalBottomSheet<Object>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.t('new.gallery'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            if (state.gateway.supportsUploads) ...[
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      compact: true,
                      icon: Icons.photo_camera_outlined,
                      label: s.t('new.camera'),
                      onPressed: () =>
                          Navigator.pop(context, ImageSource.camera),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SecondaryButton(
                      compact: true,
                      icon: Icons.photo_library_outlined,
                      label: s.t('new.library'),
                      onPressed: () =>
                          Navigator.pop(context, ImageSource.gallery),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 4),
            Text(
              state.gateway.supportsUploads
                  ? s.t('new.orSample')
                  : s.t('new.galleryNote'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, c) {
                const gap = 10.0;
                final side = (c.maxWidth - gap * 2) / 3;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final p in samplePhotos)
                      SizedBox(
                        width: side,
                        child: InkWell(
                          onTap: () => Navigator.pop(context, p),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PhotoTile(photo: p, size: side),
                              const SizedBox(height: 4),
                              Text(
                                p.aiCategory == null
                                    ? s.t('new.unclearPhoto')
                                    : s.category(p.scene),
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    ),
  );
}
