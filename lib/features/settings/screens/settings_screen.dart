import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';
import 'account_screen.dart';
import 'appearance_screen.dart';
import 'blocked_contacts_screen.dart';
import 'privacy_screen.dart';
import 'security_screen.dart';
import 'status_privacy_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _tile(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          leading: Icon(icon),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => page),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return KarlinkPage(
      maxWidth: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const KarlinkBackHeader(compact: false),
          const SizedBox(height: 18),
          Text(
            'Paramètres',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          _tile(context, Icons.manage_accounts_rounded, 'Compte', const AccountScreen()),
          _tile(context, Icons.privacy_tip_rounded, 'Confidentialité', const PrivacyScreen()),
          _tile(context, Icons.brightness_6_rounded, 'Apparence', const AppearanceScreen()),
          _tile(context, Icons.block_rounded, 'Contacts bloqués', const BlockedContactsScreen()),
          _tile(context, Icons.visibility_off_rounded, 'Confidentialité des statuts', const StatusPrivacyScreen()),
          _tile(context, Icons.shield_rounded, 'Sécurité', const SecurityScreen()),
        ],
      ),
    );
  }
}
