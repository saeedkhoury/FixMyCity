/// SCR-08 Set Location (MK-16): a pin on a map (FR-21) and a typed location
/// (FR-15) on one screen. Either is enough; the map is never required.
library;

import 'package:flutter/material.dart';

import '../../domain/rules.dart';
import '../../l10n/strings.dart';
import '../../state/app_state.dart';
import '../location_pin_map.dart';
import '../theme.dart';
import '../widgets.dart';

/// What the Resident confirmed: a text, a position, or both.
class LocationChoice {
  const LocationChoice({this.text, this.coordinates});
  final String? text;
  final String? coordinates;
}

/// The part of the screen's height the map takes.
const double _mapShare = 0.38;

class SetLocationScreen extends StatefulWidget {
  const SetLocationScreen({
    super.key,
    this.text,
    this.coordinates,
    this.typeFirst = false,
  });

  final String? text;
  final String? coordinates;

  /// Opens with the cursor in the text field ("Enter manually").
  final bool typeFirst;

  @override
  State<SetLocationScreen> createState() => _SetLocationScreenState();
}

class _SetLocationScreenState extends State<SetLocationScreen> {
  late final _text = TextEditingController(text: widget.text ?? '');
  late final _pin = PinMapController(coordinates: widget.coordinates);
  bool _empty = false;

  @override
  void dispose() {
    _text.dispose();
    _pin.dispose();
    super.dispose();
  }

  void _confirm() {
    final text = cleanText(_text.text);
    final coordinates = _pin.coordinates;
    if (text == null && coordinates == null) {
      setState(() => _empty = true);
      return;
    }
    Navigator.pop(
      context,
      LocationChoice(text: text, coordinates: coordinates),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context).strings;
    // While the keyboard is open the text field needs the space.
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    return PageShell(
      title: s.t('loc.title'),
      header: Visibility(
        visible: !typing,
        maintainState: true,
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * _mapShare,
          child: LocationPinMap(controller: _pin),
        ),
      ),
      children: [
        ListenableBuilder(
          listenable: _pin,
          builder: (context, _) => _PinControls(pin: _pin, strings: s),
        ),
        SectionLabel(s.t('pin.orType')),
        Text(s.t('loc.guide'), style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 10),
        TextField(
          controller: _text,
          autofocus: widget.typeFirst,
          maxLength: maxLocationLength,
          maxLines: 2,
          minLines: 1,
          onSubmitted: (_) => _confirm(),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.place_outlined),
            hintText: s.t('loc.hint'),
          ),
        ),
        if (_empty) FieldError(s.t('pin.nothing')),
        const SizedBox(height: 20),
        PrimaryButton(label: s.t('loc.confirm'), onPressed: _confirm),
        const SizedBox(height: 10),
        SecondaryButton(
          label: s.t('common.cancel'),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}

/// Everything the map can do, as buttons (NFR-A11), and what happened last,
/// read out by a screen reader.
class _PinControls extends StatelessWidget {
  const _PinControls({required this.pin, required this.strings});
  final PinMapController pin;
  final Strings strings;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    if (pin.failed) {
      return Semantics(
        liveRegion: true,
        child: InfoBox(text: s.t('pin.failed'), icon: Icons.map_outlined),
      );
    }
    final placed = pin.coordinates != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          liveRegion: true,
          child: pin.refused
              ? FieldError(s.t('pin.outside'))
              : Text(s.t(placed ? 'pin.placed' : 'pin.guide')),
        ),
        const SizedBox(height: 8),
        if (!placed)
          SecondaryButton(
            compact: true,
            icon: Icons.add_location_alt_outlined,
            label: s.t('pin.middle'),
            onPressed: pin.placeInMiddle,
          )
        else ...[
          // The map is not mirrored (FR-62), so west stays on the left.
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _arrow(PinStep.west, Icons.arrow_back, s.t('pin.west')),
                _arrow(PinStep.north, Icons.arrow_upward, s.t('pin.north')),
                _arrow(PinStep.south, Icons.arrow_downward, s.t('pin.south')),
                _arrow(PinStep.east, Icons.arrow_forward, s.t('pin.east')),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SecondaryButton(
            compact: true,
            icon: Icons.location_off_outlined,
            label: s.t('pin.remove'),
            onPressed: pin.remove,
          ),
        ],
      ],
    );
  }

  Widget _arrow(PinStep step, IconData icon, String label) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: IconButton.outlined(
      tooltip: label,
      color: Palette.blue,
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      onPressed: () => pin.move(step),
      icon: Icon(icon),
    ),
  );
}
