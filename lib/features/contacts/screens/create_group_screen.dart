import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final Set<String> selected = <String>{};
  final List<String> people = <String>[
    'Alice Martin',
    'Alexandre Dubois',
    'Amélie Laurent',
    'Benjamin Moreau',
  ];

  @override
  Widget build(BuildContext context) {
    return KarlinkPage(
      maxWidth: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const KarlinkBackHeader(),
          const SizedBox(height: 20),
          Text(
            'Nouveau groupe',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: <Widget>[
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Nom du groupe',
                    prefixIcon: Icon(Icons.groups_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                for (final String person in people)
                  CheckboxListTile(
                    value: selected.contains(person),
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          selected.add(person);
                        } else {
                          selected.remove(person);
                        }
                      });
                    },
                    title: Text(person),
                    secondary: CircleAvatar(child: Text(person[0])),
                  ),
                GradientButton(
                  label: 'Créer le groupe',
                  onPressed: selected.isEmpty ? null : () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
