import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';
import '../../news/screens/news_screen.dart';
import '../../settings/screens/settings_screen.dart';
import 'bio_screen.dart';
import 'edit_profile_screen.dart';
import 'profile_photo_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
    final ProfileData profile = context.watch<AppStore>().profile;

    return KarlinkPage(
      maxWidth: 520,
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Expanded(child: Center(child: KarlinkLogo(compact: true))),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
                ),
                icon: const Icon(Icons.settings_rounded),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Profil',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 14),
          GlassCard(
            child: Column(
              children: <Widget>[
                CircleAvatar(
                  radius: 55,
                  backgroundImage: profile.photo != null
                      ? MemoryImage(profile.photo!)
                      : null,
                  child: profile.photo == null
                      ? const Icon(Icons.person_rounded, size: 55)
                      : null,
                ),
                const SizedBox(height: 10),
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 25,
                  ),
                ),
                Text(profile.bio, textAlign: TextAlign.center),
                const SizedBox(height: 10),
                Text(profile.phone),
                Text(profile.email),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _tile(context, Icons.manage_accounts_rounded, 'Modifier le profil', const EditProfileScreen()),
          _tile(context, Icons.camera_alt_rounded, 'Photo de profil', const ProfilePhotoScreen()),
          _tile(context, Icons.description_rounded, 'Bio', const BioScreen()),
          _tile(context, Icons.settings_rounded, 'Paramètres', const SettingsScreen()),
          _tile(context, Icons.newspaper_rounded, 'Actualités Karlink', const NewsScreen()),
        ],
      ),
    );
  }
}
