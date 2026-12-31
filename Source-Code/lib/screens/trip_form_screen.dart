import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/trip.dart';
import '../services/packing_generator.dart';
import 'trip_checklist_screen.dart';

class TripFormScreen extends StatefulWidget {
  const TripFormScreen({super.key, this.initialTrip});

  final Trip? initialTrip;

  @override
  State<TripFormScreen> createState() => _TripFormScreenState();
}

class _TripFormScreenState extends State<TripFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _destinationController;
  late final TextEditingController _customTypeController;
  late final TextEditingController _notesController;

  late DateTime _startDate;
  late DateTime _endDate;
  late String _tripType;
  late String _weather;
  late int _travelers;
  String? _dateError;

  @override
  void initState() {
    super.initState();
    final t = widget.initialTrip;
    final today = DateUtils.dateOnly(DateTime.now());
    _nameController = TextEditingController(text: t?.name ?? '');
    _destinationController = TextEditingController(text: t?.destination ?? '');
    _notesController = TextEditingController(text: t?.notes ?? '');
    _startDate = t?.startDate ?? today;
    _endDate = t?.endDate ?? today.add(const Duration(days: 2));

    final initialType = t?.tripType ?? 'Weekend';
    final isPreset = AppConstants.tripTypes.contains(initialType);
    _tripType = isPreset ? initialType : 'Custom';
    _customTypeController =
        TextEditingController(text: isPreset ? '' : initialType);

    final validWeather = AppConstants.weatherOptions.any(
      (w) => w.label == (t?.weather ?? ''),
    );
    _weather = validWeather ? t!.weather : 'Mild';
    _travelers = t?.travelers ?? 1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _destinationController.dispose();
    _customTypeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  int get _durationDays => _endDate.difference(_startDate).inDays + 1;

  IconData _tripTypeIcon(String type) => switch (type) {
        'Weekend' => Icons.weekend_outlined,
        'Trekking' => Icons.terrain_outlined,
        'Business' => Icons.business_center_outlined,
        _ => Icons.tune_outlined,
      };

  IconData _weatherIcon(String label) => switch (label) {
        'Hot' => Icons.wb_sunny_outlined,
        'Cold' => Icons.ac_unit_outlined,
        'Rainy' => Icons.umbrella_outlined,
        _ => Icons.cloud_outlined,
      };

  Future<void> _pickDate({required bool isStart}) async {
    final initial = isStart ? _startDate : _endDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
      } else {
        _endDate = picked;
      }
      _dateError = _endDate.isBefore(_startDate)
          ? 'End date cannot be before start date.'
          : null;
    });
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Trip? _buildValidatedTrip({required bool generateItems}) {
    final formValid = _formKey.currentState?.validate() ?? false;
    final datesValid = !_endDate.isBefore(_startDate);
    setState(() {
      _dateError = datesValid ? null : 'End date cannot be before start date.';
    });
    if (!formValid || !datesValid) return null;

    final resolvedType = _tripType == 'Custom'
        ? _customTypeController.text.trim()
        : _tripType;
    final finalType = resolvedType.isEmpty ? 'Custom' : resolvedType;
    final now = DateTime.now();
    final durationDays = _endDate.difference(_startDate).inDays + 1;
    final baseItems = widget.initialTrip?.items ?? const [];

    final items = generateItems
        ? PackingGenerator.generate(
            tripType: finalType,
            durationDays: durationDays,
            weather: _weather,
            travelers: _travelers,
            existingItems: baseItems,
          )
        : baseItems;

    return Trip(
      id: widget.initialTrip?.id ?? 'trip_${now.microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      destination: _destinationController.text.trim(),
      startDate: _startDate,
      endDate: _endDate,
      tripType: finalType,
      weather: _weather,
      travelers: _travelers,
      notes: _notesController.text.trim(),
      items: items,
      isArchived: widget.initialTrip?.isArchived ?? false,
      createdAt: widget.initialTrip?.createdAt ?? now,
      updatedAt: now,
    );
  }

  void _submit() {
    final trip = _buildValidatedTrip(generateItems: false);
    if (trip == null) return;
    Navigator.of(context).pop(trip);
  }

  void _generateAndOpen() {
    final trip = _buildValidatedTrip(generateItems: true);
    if (trip == null) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => TripChecklistScreen(trip: trip),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialTrip != null;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit trip' : 'Create trip'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Trip name',
                  hintText: 'e.g. Goa Weekend',
                  prefixIcon: Icon(Icons.luggage_outlined),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Please enter a trip name.';
                  if (text.length < 2) {
                    return 'Trip name must be at least 2 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _destinationController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Destination',
                  hintText: 'e.g. Goa, India',
                  prefixIcon: Icon(Icons.place_outlined),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Please enter a destination.';
                  if (text.length < 2) {
                    return 'Destination must be at least 2 characters.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              Text('Travel dates', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDate(isStart: true),
                      icon: const Icon(Icons.calendar_today_outlined, size: 18),
                      label: Text(_formatDate(_startDate)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDate(isStart: false),
                      icon: const Icon(Icons.event_outlined, size: 18),
                      label: Text(_formatDate(_endDate)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (_dateError != null)
                Text(
                  _dateError!,
                  style: textTheme.bodySmall?.copyWith(color: colors.error),
                )
              else
                Text(
                  'Duration: $_durationDays ${_durationDays == 1 ? 'day' : 'days'}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              const SizedBox(height: 18),
              Text('Trip type', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppConstants.tripTypes
                    .map(
                      (type) => ChoiceChip(
                        avatar: Icon(_tripTypeIcon(type), size: 18),
                        label: Text(type),
                        selected: _tripType == type,
                        onSelected: (_) => setState(() => _tripType = type),
                      ),
                    )
                    .toList(),
              ),
              if (_tripType == 'Custom') ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _customTypeController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Custom trip type',
                    hintText: 'e.g. Festival, Road trip',
                    prefixIcon: Icon(Icons.edit_outlined),
                  ),
                  validator: (value) {
                    if (_tripType != 'Custom') return null;
                    if ((value?.trim() ?? '').isEmpty) {
                      return 'Please enter a custom trip type.';
                    }
                    return null;
                  },
                ),
              ],
              const SizedBox(height: 18),
              Text('Expected weather', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              ...AppConstants.weatherOptions.map((option) {
                final selected = _weather == option.label;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    color: selected ? colors.primaryContainer : null,
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      leading: Icon(
                        _weatherIcon(option.label),
                        color: selected ? colors.primary : colors.onSurfaceVariant,
                      ),
                      title: Text(
                        option.label,
                        style: textTheme.titleMedium?.copyWith(
                          color: selected ? colors.onPrimaryContainer : null,
                        ),
                      ),
                      subtitle: Text(option.description),
                      trailing: selected
                          ? Icon(Icons.check_circle, color: colors.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => setState(() => _weather = option.label),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.group_outlined),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text('Travelers', style: textTheme.titleMedium),
                      ),
                      IconButton(
                        onPressed: _travelers > 1
                            ? () => setState(() => _travelers--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('$_travelers', style: textTheme.titleMedium),
                      IconButton(
                        onPressed: () => setState(() => _travelers++),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Any reminders for this trip',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: _generateAndOpen,
                icon: const Icon(Icons.auto_awesome_outlined),
                label: const Text('Generate packing list'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _submit,
                icon: Icon(isEditing ? Icons.save_outlined : Icons.check),
                label: Text(isEditing ? 'Save changes' : 'Create trip'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
