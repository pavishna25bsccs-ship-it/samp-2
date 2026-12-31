import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';

class ForgottenItemsScreen extends StatelessWidget {
  const ForgottenItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgotten items')),
      body: const EmptyState(
        icon: Icons.warning_amber_rounded,
        title: 'Nothing forgotten',
        subtitle: 'Items you miss on trips will be tracked here for next time.',
      ),
    );
  }
}
