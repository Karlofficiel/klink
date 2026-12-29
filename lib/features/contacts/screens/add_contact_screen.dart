import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class AddContactScreen extends StatelessWidget {
  const AddContactScreen({super.key});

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
            'Nouveau contact',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 18),
          GlassCard(
            child: Column(
              children: <Widget>[
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Nom complet',
                    prefixIcon: Icon(Icons.person_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Téléphone',
                    prefixIcon: Icon(Icons.phone_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Email (optionnel)',
                    prefixIcon: Icon(Icons.mail_rounded),
                  ),
                ),
                const SizedBox(height: 20),
                GradientButton(
                  label: 'Enregistrer',
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
