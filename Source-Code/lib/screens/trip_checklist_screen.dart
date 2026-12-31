import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/packing_item.dart';
import '../models/trip.dart';
import '../widgets/empty_state.dart';

class TripChecklistScreen extends StatefulWidget {
  const TripChecklistScreen({
    super.key,
    required this.trip,
    this.onTripChanged,
  });

  final Trip trip;
  final ValueChanged<Trip>? onTripChanged;

  @override
  State<TripChecklistScreen> createState() => _TripChecklistScreenState();
}

class _TripChecklistScreenState extends State<TripChecklistScreen> {
  late Trip _trip = widget.trip;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  String _statusFilter = 'All';

  void _commitItems(List<PackingItem> items) {
    setState(() => _trip = _trip.copyWith(items: items));
    widget.onTripChanged?.call(_trip);
  }

  Future<void> _confirmResetChecklist() async {
    if (_trip.packedCount == 0) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset checklist?'),
        content: const Text(
          'This will mark all packed items as unpacked. Your items and quantities will be kept.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    _commitItems(
      _trip.items.map((i) => i.copyWith(isPacked: false)).toList(),
    );
  }

  bool _matchesFilters(PackingItem item) {
    final query = _searchQuery.trim().toLowerCase();
    final matchesQuery = query.isEmpty ||
        item.name.toLowerCase().contains(query) ||
        item.notes.toLowerCase().contains(query);
    final matchesCategory =
        _selectedCategory == 'All' || item.category == _selectedCategory;
    final matchesStatus = switch (_statusFilter) {
      'Packed' => item.isPacked,
      'Unpacked' => !item.isPacked,
      _ => true,
    };
    return matchesQuery && matchesCategory && matchesStatus;
  }

  void _toggleItem(PackingItem item) {
    _commitItems(
      _trip.items
          .map((i) => i.id == item.id ? i.copyWith(isPacked: !i.isPacked) : i)
          .toList(),
    );
  }

  void _updateQuantity(PackingItem item, int delta) {
    final nextQty = item.quantity + delta;
    if (nextQty < 1) return;
    _commitItems(
      _trip.items
          .map((i) => i.id == item.id ? i.copyWith(quantity: nextQty) : i)
          .toList(),
    );
  }

  void _deleteItem(PackingItem item) {
    final previous = List<PackingItem>.from(_trip.items);
    _commitItems(_trip.items.where((i) => i.id != item.id).toList());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed "${item.name}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => _commitItems(previous),
        ),
      ),
    );
  }

  Future<void> _showItemDialog({PackingItem? existing}) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final qtyController = TextEditingController(
      text: (existing?.quantity ?? 1).toString(),
    );
    final notesController = TextEditingController(text: existing?.notes ?? '');
    var category = existing?.category ?? AppConstants.categories.first;
    var isEssential = existing?.isEssential ?? false;
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<PackingItem>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add item' : 'Edit item'),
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
                        .map(
                          (c) => DropdownMenuItem(value: c, child: Text(c)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setDialogState(() => category = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: qtyController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Quantity'),
                    validator: (value) {
                      final parsed = int.tryParse(value?.trim() ?? '');
                      if (parsed == null || parsed < 1) {
                        return 'Quantity must be at least 1.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: notesController,
                    decoration: const InputDecoration(labelText: 'Notes (optional)'),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Essential item'),
                    value: isEssential,
                    onChanged: (value) =>
                        setDialogState(() => isEssential = value),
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
                final item = PackingItem(
                  id: existing?.id ?? 'item_${now.microsecondsSinceEpoch}',
                  name: nameController.text.trim(),
                  category: category,
                  quantity: int.parse(qtyController.text.trim()),
                  isPacked: existing?.isPacked ?? false,
                  isEssential: isEssential,
                  notes: notesController.text.trim(),
                  createdAt: existing?.createdAt ?? now,
                  updatedAt: now,
                );
                Navigator.of(context).pop(item);
              },
              child: Text(existing == null ? 'Add' : 'Save'),
            ),
          ],
        ),
      ),
    );

    nameController.dispose();
    qtyController.dispose();
    notesController.dispose();

    if (result == null) return;
    if (existing == null) {
      _commitItems([..._trip.items, result]);
    } else {
      _commitItems(
        _trip.items.map((i) => i.id == existing.id ? result : i).toList(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percent = (_trip.progress * 100).round();
    final remaining = _trip.totalCount - _trip.packedCount;
    final filteredItems = _trip.items.where(_matchesFilters).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_trip.name),
        actions: [
          if (_trip.packedCount > 0)
            IconButton(
              tooltip: 'Reset checklist',
              onPressed: _confirmResetChecklist,
              icon: const Icon(Icons.restart_alt),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showItemDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add item'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 88),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Packing progress', style: textTheme.titleMedium),
                        Text(
                          '$percent%',
                          style: textTheme.titleMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _trip.progress,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_trip.packedCount} packed · $remaining remaining (${_trip.totalCount} total)',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: const InputDecoration(
                hintText: 'Search packing items...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Unpacked', 'Packed']
                    .map(
                      (status) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(status),
                          selected: _statusFilter == status,
                          onSelected: (_) =>
                              setState(() => _statusFilter = status),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', ...AppConstants.categories]
                    .map(
                      (cat) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat),
                          selected: _selectedCategory == cat,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = cat),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            if (filteredItems.isEmpty)
              EmptyState(
                icon: Icons.checklist_outlined,
                title: _trip.items.isEmpty
                    ? 'Checklist is empty'
                    : 'No matching items',
                subtitle: _trip.items.isEmpty
                    ? 'Tap "Add item" to organize items by category.'
                    : 'Try adjusting your search or filter chips.',
              )
            else
              ...AppConstants.categories.map((category) {
                final items = filteredItems
                    .where((item) => item.category == category)
                    .toList();
                if (items.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(category, style: textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Card(
                        child: Column(
                          children: items
                              .map(
                                (item) => CheckboxListTile(
                                  value: item.isPacked,
                                  onChanged: (_) => _toggleItem(item),
                                  title: Text(
                                    item.name,
                                    style: TextStyle(
                                      decoration: item.isPacked
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                  subtitle: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('Qty: ${item.quantity}'),
                                      if (item.isEssential) ...[
                                        const SizedBox(width: 6),
                                        Icon(
                                          Icons.star,
                                          size: 16,
                                          color: colors.secondary,
                                        ),
                                      ],
                                    ],
                                  ),
                                  secondary: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        tooltip: 'Decrease quantity',
                                        onPressed: item.quantity > 1
                                            ? () => _updateQuantity(item, -1)
                                            : null,
                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                          size: 20,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Increase quantity',
                                        onPressed: () =>
                                            _updateQuantity(item, 1),
                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                          size: 20,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Edit item',
                                        onPressed: () =>
                                            _showItemDialog(existing: item),
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                          size: 20,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Delete item',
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
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
