import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class BlockedContactsScreen extends StatelessWidget {
  const BlockedContactsScreen({super.key});

  static const List<String> people = <String>[
    'Alice Martin',
    'Alexandre Dubois',
    'Amélie Laurent',
    'Benjamin Moreau',
    'Chloé Bernard',
    'David Petit',
    'Émilie Robert',
  ];

  @override
  Widget build(BuildContext context) {
    final AppStore store = context.watch<AppStore>();
    return KarlinkPage(
      maxWidth: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const KarlinkBackHeader(),
          const SizedBox(height: 20),
          Text(
            'Contacts bloqués',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: <Widget>[
                for (final String name in people)
                  SwitchListTile(
                    value: store.blockedContacts.contains(name),
                    onChanged: (_) => store.toggleBlocked(name),
                    title: Text(name),
                    subtitle: Text(
                      store.blockedContacts.contains(name)
                          ? 'Bloqué'
                          : 'Débloqué',
                    ),
                    secondary: CircleAvatar(child: Text(name[0])),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
