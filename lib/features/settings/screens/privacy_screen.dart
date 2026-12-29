import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static const List<String> people = <String>[
    'Alice Martin',
    'Alexandre Dubois',
    'Amélie Laurent',
    'Benjamin Moreau',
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
            'Confidentialité',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          const GlassCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.visibility_rounded),
                  title: Text('Dernière connexion'),
                  subtitle: Text('Mes contacts'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.account_circle_rounded),
                  title: Text('Photo de profil'),
                  subtitle: Text('Mes contacts'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.description_rounded),
                  title: Text('Bio'),
                  subtitle: Text('Tout le monde'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            child: Column(
              children: <Widget>[
                for (final String name in people)
                  ListTile(
                    leading: CircleAvatar(child: Text(name[0])),
                    title: Text(name),
                    subtitle: Text(
                      store.blockedContacts.contains(name)
                          ? 'Bloqué'
                          : 'Débloqué',
                    ),
                    trailing: TextButton(
                      onPressed: () => store.toggleBlocked(name),
                      child: Text(
                        store.blockedContacts.contains(name)
                            ? 'Débloquer'
                            : 'Bloquer',
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
