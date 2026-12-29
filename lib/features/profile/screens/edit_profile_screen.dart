import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController name;
  late final TextEditingController phone;
  late final TextEditingController email;

  @override
  void initState() {
    super.initState();
    final ProfileData p = context.read<AppStore>().profile;
    name = TextEditingController(text: p.name);
    phone = TextEditingController(text: p.phone);
    email = TextEditingController(text: p.email);
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    email.dispose();
    super.dispose();
  }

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
            'Modifier le profil',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: <Widget>[
                TextField(
                  controller: name,
                  decoration: const InputDecoration(hintText: 'Nom complet'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phone,
                  decoration: const InputDecoration(hintText: 'Téléphone'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: email,
                  decoration: const InputDecoration(hintText: 'Email'),
                ),
                const SizedBox(height: 18),
                GradientButton(
                  label: 'Enregistrer',
                  onPressed: () {
                    context.read<AppStore>().updateProfile(
                          name.text.trim(),
                          phone.text.trim(),
                          email.text.trim(),
                        );
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
