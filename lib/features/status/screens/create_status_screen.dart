import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/native/media_manager.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class CreateStatusScreen extends StatefulWidget {
  const CreateStatusScreen({super.key});

  @override
  State<CreateStatusScreen> createState() => _CreateStatusScreenState();
}

class _CreateStatusScreenState extends State<CreateStatusScreen> {
  final MediaManager media = MediaManager();
  Uint8List? image;

  Future<void> pick(bool camera) async {
    final Uint8List? bytes = camera ? await media.camera() : await media.gallery();
    if (mounted && bytes != null) setState(() => image = bytes);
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
            'Nouveau statut',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 340,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(24),
            ),
            child: image == null
                ? const Center(
                    child: Icon(Icons.add_photo_alternate_outlined, size: 70),
                  )
                : Image.memory(image!, fit: BoxFit.cover),
          ),
          const SizedBox(height: 14),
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
            label: 'Publier le statut',
            onPressed: image == null
                ? null
                : () {
                    context.read<AppStore>().addImageStatus(image!);
                    Navigator.pop(context);
                  },
          ),
        ],
      ),
    );
  }
}
