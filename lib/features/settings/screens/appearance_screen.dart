import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController theme = context.watch<ThemeController>();
    return KarlinkPage(
      maxWidth: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const KarlinkBackHeader(),
          const SizedBox(height: 20),
          Text(
            'Apparence',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: <Widget>[
                RadioListTile<bool>(
                  value: false,
                  groupValue: theme.isDark,
                  onChanged: (_) => theme.setDark(false),
                  title: const Text('Clair'),
                  secondary: const Icon(Icons.light_mode_rounded),
                ),
                RadioListTile<bool>(
                  value: true,
                  groupValue: theme.isDark,
                  onChanged: (_) => theme.setDark(true),
                  title: const Text('Sombre'),
                  secondary: const Icon(Icons.dark_mode_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
