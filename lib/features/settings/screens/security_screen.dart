import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool twoFactor = false;
  bool biometric = false;
  bool alerts = true;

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
            'Sécurité',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: <Widget>[
                SwitchListTile(
                  value: twoFactor,
                  onChanged: (bool value) => setState(() => twoFactor = value),
                  title: const Text('Double authentification'),
                  secondary: const Icon(Icons.verified_user_rounded),
                ),
                SwitchListTile(
                  value: biometric,
                  onChanged: (bool value) => setState(() => biometric = value),
                  title: const Text('Déverrouillage biométrique'),
                  secondary: const Icon(Icons.fingerprint_rounded),
                ),
                SwitchListTile(
                  value: alerts,
                  onChanged: (bool value) => setState(() => alerts = value),
                  title: const Text('Alertes de sécurité'),
                  secondary: const Icon(Icons.security_rounded),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const GlassCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.devices_rounded),
                  title: Text('Appareils connectés'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.history_rounded),
                  title: Text('Activité de connexion'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.key_rounded),
                  title: Text('Modifier le mot de passe'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
