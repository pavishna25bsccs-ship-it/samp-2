import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/trip.dart';

class TripFormScreen extends StatefulWidget {
  const TripFormScreen({super.key, this.initialTrip});

  final Trip? initialTrip;

  @override
  State<TripFormScreen> createState() => _TripFormScreenState();
}

class _TripFormScreenState extends State<TripFormScreen> {
  static const weatherOptions = <String>[
    'Sunny',
    'Moderate',
    'Rainy',
    'Cold',
    'Humid',
  ];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _destinationController;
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
    _tripType = t?.tripType ?? AppConstants.tripTypes.first;
    _weather = t?.weather ?? 'Moderate';
    _travelers = t?.travelers ?? 1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _destinationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  int get _durationDays => _endDate.difference(_startDate).inDays + 1;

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

  void _submit() {
    final formValid = _formKey.currentState?.validate() ?? false;
    final datesValid = !_endDate.isBefore(_startDate);
    setState(() {
      _dateError =
          datesValid ? null : 'End date cannot be before start date.';
    });
    if (!formValid || !datesValid) return;

    final now = DateTime.now();
    final trip = Trip(
      id: widget.initialTrip?.id ?? 'trip_${now.microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      destination: _destinationController.text.trim(),
      startDate: _startDate,
      endDate: _endDate,
      tripType: _tripType,
      weather: _weather,
      travelers: _travelers,
      notes: _notesController.text.trim(),
      items: widget.initialTrip?.items ?? const [],
      isArchived: widget.initialTrip?.isArchived ?? false,
      createdAt: widget.initialTrip?.createdAt ?? now,
      updatedAt: now,
    );
    Navigator.of(context).pop(trip);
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
                        label: Text(type),
                        selected: _tripType == type,
                        onSelected: (_) => setState(() => _tripType = type),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 18),
              Text('Expected weather', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: weatherOptions
                    .map(
                      (w) => ChoiceChip(
                        label: Text(w),
                        selected: _weather == w,
                        onSelected: (_) => setState(() => _weather = w),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 18),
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
