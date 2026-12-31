import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';

class TemplatesScreen extends StatelessWidget {
  const TemplatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Templates')),
      body: const EmptyState(
        icon: Icons.checklist_outlined,
        title: 'Reusable packing lists',
        subtitle: 'Built-in and custom trip templates will appear here.',
      ),
    );
  }
}
