import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, this.onDataCleared});

  final VoidCallback? onDataCleared;

  Future<void> _confirmAndClear(
    BuildContext context, {
    required String title,
    required String message,
    required Future<void> Function(SharedPreferences prefs) action,
    required String doneMessage,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final prefs = await SharedPreferences.getInstance();
    await action(prefs);
    onDataCleared?.call();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(doneMessage)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings & privacy')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(Icons.luggage_outlined, color: colors.primary),
                ),
                title: Text(
                  AppConstants.appName,
                  style: textTheme.titleMedium,
                ),
                subtitle: const Text('Version 1.0.0 · 100% offline'),
              ),
            ),
            const SizedBox(height: 18),
            Text('Privacy', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.phonelink_lock_outlined,
                        color: colors.primary),
                    title: const Text('On-device storage only'),
                    subtitle: const Text(
                      'All trips, checklists, templates, and forgotten items stay on your device.',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.no_accounts_outlined,
                        color: colors.primary),
                    title: const Text('No account required'),
                    subtitle: const Text(
                      'Use every feature immediately with no sign-in or cloud sync.',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading:
                        Icon(Icons.wifi_off_outlined, color: colors.primary),
                    title: const Text('No internet or extra permissions'),
                    subtitle: const Text(
                      'Works fully offline without tracking or unnecessary permissions.',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text('Local data management', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading:
                        Icon(Icons.delete_sweep_outlined, color: colors.error),
                    title: const Text('Delete saved trips'),
                    subtitle:
                        const Text('Removes all trips and checklist progress.'),
                    onTap: () => _confirmAndClear(
                      context,
                      title: 'Delete all saved trips?',
                      message:
                          'This permanently deletes all trips and checklists from this device.',
                      action: (prefs) =>
                          prefs.remove(AppConstants.storageTripsKey),
                      doneMessage: 'Saved trips deleted.',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading:
                        Icon(Icons.restart_alt_outlined, color: colors.error),
                    title: const Text('Reset templates to default'),
                    subtitle: const Text(
                      'Restores Weekend, Trekking, and Business starter templates.',
                    ),
                    onTap: () => _confirmAndClear(
                      context,
                      title: 'Reset templates?',
                      message:
                          'Custom templates will be removed and built-in templates restored.',
                      action: (prefs) =>
                          prefs.remove(AppConstants.storageTemplatesKey),
                      doneMessage: 'Templates reset to defaults.',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading:
                        Icon(Icons.warning_amber_rounded, color: colors.error),
                    title: const Text('Clear all local data'),
                    subtitle: const Text(
                      'Removes all trips, templates, and saved preferences.',
                    ),
                    onTap: () => _confirmAndClear(
                      context,
                      title: 'Clear all local data?',
                      message:
                          'This permanently removes all PackSmart data stored on this device.',
                      action: (prefs) => prefs.clear(),
                      doneMessage: 'All local data cleared.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
