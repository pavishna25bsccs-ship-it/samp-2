import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/forgotten_item.dart';
import '../widgets/empty_state.dart';

class ForgottenItemsScreen extends StatefulWidget {
  const ForgottenItemsScreen({
    super.key,
    this.initialItems = const [],
    this.onItemsChanged,
  });

  final List<ForgottenItem> initialItems;
  final ValueChanged<List<ForgottenItem>>? onItemsChanged;

  @override
  State<ForgottenItemsScreen> createState() => _ForgottenItemsScreenState();
}

class _ForgottenItemsScreenState extends State<ForgottenItemsScreen> {
  late List<ForgottenItem> _items = List<ForgottenItem>.from(widget.initialItems);

  void _commit(List<ForgottenItem> next) {
    setState(() => _items = next);
    widget.onItemsChanged?.call(_items);
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  void _deleteItem(ForgottenItem item) {
    final previous = List<ForgottenItem>.from(_items);
    _commit(_items.where((i) => i.id != item.id).toList());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed "${item.name}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => _commit(previous),
        ),
      ),
    );
  }

  Future<void> _showItemDialog({ForgottenItem? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final destinationController =
        TextEditingController(text: existing?.destination ?? '');
    final notesController = TextEditingController(text: existing?.notes ?? '');
    var category = existing?.category ?? AppConstants.categories.first;
    var tripType = existing?.tripType ?? AppConstants.tripTypes.first;
    var date = existing?.forgottenDate ?? DateUtils.dateOnly(DateTime.now());
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<ForgottenItem>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            existing == null ? 'Log forgotten item' : 'Edit forgotten item',
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(labelText: 'Item name'),
                    validator: (value) {
                      if ((value?.trim() ?? '').isEmpty) {
                        return 'Please enter an item name.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: AppConstants.categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setDialogState(() => category = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: tripType,
                    decoration: const InputDecoration(labelText: 'Trip type'),
                    items: AppConstants.tripTypes
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setDialogState(() => tripType = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: destinationController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(labelText: 'Destination'),
                    validator: (value) {
                      if ((value?.trim() ?? '').isEmpty) {
                        return 'Please enter a destination.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: date,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        setDialogState(() => date = picked);
                      }
                    },
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text('Date: ${_formatDate(date)}'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: notesController,
                    decoration:
                        const InputDecoration(labelText: 'Notes (optional)'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (!(formKey.currentState?.validate() ?? false)) return;
                final now = DateTime.now();
                final item = ForgottenItem(
                  id: existing?.id ?? 'forgotten_${now.microsecondsSinceEpoch}',
                  tripId: existing?.tripId ?? 'manual',
                  name: nameController.text.trim(),
                  category: category,
                  tripType: tripType,
                  destination: destinationController.text.trim(),
                  forgottenDate: date,
                  notes: notesController.text.trim(),
                  createdAt: existing?.createdAt ?? now,
                  updatedAt: now,
                );
                Navigator.of(context).pop(item);
              },
              child: Text(existing == null ? 'Save' : 'Update'),
            ),
          ],
        ),
      ),
    );

    nameController.dispose();
    destinationController.dispose();
    notesController.dispose();

    if (result == null) return;
    if (existing == null) {
      _commit([..._items, result]);
    } else {
      _commit(_items.map((i) => i.id == existing.id ? result : i).toList());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Forgotten items')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showItemDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Log item'),
      ),
      body: SafeArea(
        child: _items.isEmpty
            ? const EmptyState(
                icon: Icons.warning_amber_rounded,
                title: 'No forgotten items logged',
                subtitle:
                    'Manually record items you actually missed after a trip. Unchecked items are never assumed forgotten.',
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 88),
                itemCount: _items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colors.secondaryContainer,
                        child: Icon(
                          Icons.warning_amber_rounded,
                          color: colors.onSecondaryContainer,
                        ),
                      ),
                      title: Text(item.name),
                      subtitle: Text(
                        '${item.destination} · ${item.tripType} · ${_formatDate(item.forgottenDate)}\n${item.category}',
                      ),
                      isThreeLine: true,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Edit forgotten item',
                            onPressed: () => _showItemDialog(existing: item),
                            icon: const Icon(Icons.edit_outlined, size: 20),
                          ),
                          IconButton(
                            tooltip: 'Delete forgotten item',
                            onPressed: () => _deleteItem(item),
                            icon: Icon(
                              Icons.delete_outline,
                              size: 20,
                              color: colors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
