import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileData profile = context.watch<AppStore>().profile;
    return KarlinkPage(
      maxWidth: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const KarlinkBackHeader(),
          const SizedBox(height: 20),
          Text(
            'Compte',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.person_rounded),
                  title: const Text('Nom'),
                  subtitle: Text(profile.name),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.phone_rounded),
                  title: const Text('Téléphone'),
                  subtitle: Text(profile.phone),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.mail_rounded),
                  title: const Text('Email'),
                  subtitle: Text(profile.email),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.password_rounded),
                  title: Text('Modifier le mot de passe'),
                  trailing: Icon(Icons.chevron_right_rounded),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.devices_rounded),
                  title: Text('Appareils connectés'),
                  trailing: Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
