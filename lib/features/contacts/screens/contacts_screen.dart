import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';
import 'add_contact_screen.dart';
import 'create_group_screen.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  String query = '';
  final List<String> names = <String>[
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
    final String q = query.toLowerCase();
    final List<String> data = names
        .where((String name) => q.isEmpty || name.toLowerCase().contains(q))
        .toList();

    return KarlinkPage(
      maxWidth: 520,
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Center(child: KarlinkLogo(compact: true)),
          const SizedBox(height: 18),
          Text(
            'Contacts',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 14),
          TextField(
            onChanged: (String value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'Rechercher un contact',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.person_add_alt_1_rounded),
              title: const Text('Nouveau contact'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => const AddContactScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          GlassCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.group_add_rounded),
              title: const Text('Nouveau groupe'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => const CreateGroupScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          for (final String name in data)
            ListTile(
              leading: CircleAvatar(child: Text(name[0])),
              title: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Disponible sur Karlink'),
              trailing: const Icon(Icons.chat_bubble_outline_rounded),
            ),
        ],
      ),
    );
  }
}
