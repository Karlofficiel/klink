import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/native/media_manager.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class ProfilePhotoScreen extends StatefulWidget {
  const ProfilePhotoScreen({super.key});

  @override
  State<ProfilePhotoScreen> createState() => _ProfilePhotoScreenState();
}

class _ProfilePhotoScreenState extends State<ProfilePhotoScreen> {
  final MediaManager media = MediaManager();
  Uint8List? selected;

  @override
  void initState() {
    super.initState();
    selected = context.read<AppStore>().profile.photo;
  }

  Future<void> pick(bool camera) async {
    final Uint8List? bytes = camera ? await media.camera() : await media.gallery();
    if (mounted && bytes != null) setState(() => selected = bytes);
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
            'Photo de profil',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 24),
          Center(
            child: CircleAvatar(
              radius: 88,
              backgroundImage: selected != null ? MemoryImage(selected!) : null,
              child: selected == null
                  ? const Icon(Icons.person_rounded, size: 80)
                  : null,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => pick(true),
                  icon: const Icon(Icons.camera_alt_rounded),
                  label: const Text('Caméra'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => pick(false),
                  icon: const Icon(Icons.photo_library_rounded),
                  label: const Text('Galerie'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          GradientButton(
            label: 'Utiliser cette photo',
            onPressed: selected == null
                ? null
                : () {
                    context.read<AppStore>().setPhoto(selected!);
                    Navigator.pop(context);
                  },
          ),
        ],
      ),
    );
  }
}
