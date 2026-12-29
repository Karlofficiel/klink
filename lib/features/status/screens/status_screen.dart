import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';
import 'create_status_screen.dart';
import 'create_text_status_screen.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  static const List<(String, String)> sampleStatuses = <(String, String)>[
    ('Thomas', 'Il y a 5 minutes'),
    ('Sophie', 'Il y a 28 minutes'),
    ('Alex', 'Il y a 2 heures'),
    ('Chloé', 'Il y a 3 heures'),
    ('Lucas', 'Hier à 18:24'),
  ];

  @override
  Widget build(BuildContext context) {
    final AppStore store = context.watch<AppStore>();
    final List<StatusItem> mine = store.activeStatuses;

    return KarlinkPage(
      maxWidth: 540,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                'Statuts',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const Spacer(),
              GradientIconButton(
                icon: Icons.camera_alt_rounded,
                tooltip: 'Statut photo',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const CreateStatusScreen(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GradientIconButton(
                icon: Icons.edit_rounded,
                tooltip: 'Statut texte',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const CreateTextStatusScreen(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 215,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                _MyStatusCard(
                  status: mine.isEmpty ? null : mine.first,
                  onAdd: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const CreateStatusScreen(),
                    ),
                  ),
                  onDelete: mine.isEmpty
                      ? null
                      : () => _confirmDelete(context, store, mine.first),
                ),
                for (int i = 0; i < sampleStatuses.length; i++)
                  _ContactStatusCard(
                    name: sampleStatuses[i].$1,
                    subtitle: sampleStatuses[i].$2,
                    index: i,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: <Widget>[
              const Text(
                'Récentes',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              if (mine.isNotEmpty)
                Text(
                  '${mine.length} statut${mine.length > 1 ? 's' : ''} actif${mine.length > 1 ? 's' : ''}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
            ],
          ),
          const SizedBox(height: 8),
          for (final (String name, String subtitle) in sampleStatuses)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              leading: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  gradient: KColors.gradient,
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: 27,
                  child: Text(name.characters.first),
                ),
              ),
              title: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(subtitle),
              trailing: const Icon(Icons.more_horiz_rounded),
            ),
          if (mine.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            const Text(
              'Mes statuts',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            for (final StatusItem status in mine)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                leading: _StatusThumb(status: status),
                title: Text(
                  status.kind == StatusKind.text
                      ? (status.text ?? 'Statut texte')
                      : 'Statut photo',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(_remainingLabel(status.expiresAt)),
                trailing: PopupMenuButton<String>(
                  onSelected: (String value) {
                    if (value == 'delete') {
                      _confirmDelete(context, store, status);
                    }
                  },
                  itemBuilder: (_) => const <PopupMenuEntry<String>>[
                    PopupMenuItem<String>(
                      value: 'delete',
                      child: Row(
                        children: <Widget>[
                          Icon(Icons.delete_outline_rounded, color: Colors.red),
                          SizedBox(width: 10),
                          Text('Supprimer'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }

  static Future<void> _confirmDelete(
    BuildContext context,
    AppStore store,
    StatusItem status,
  ) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Supprimer le statut ?'),
        content: const Text(
          'Le statut sera supprimé immédiatement avant son expiration de 24 h.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(
              'Supprimer',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) store.deleteStatus(status.id);
  }

  static String _remainingLabel(DateTime expiresAt) {
    final Duration remaining = expiresAt.difference(DateTime.now());
    if (remaining.inMinutes <= 0) return 'Expiration imminente';
    if (remaining.inHours >= 1) {
      return 'Disparaît dans ${remaining.inHours} h';
    }
    return 'Disparaît dans ${remaining.inMinutes} min';
  }
}

class _MyStatusCard extends StatelessWidget {
  const _MyStatusCard({
    required this.status,
    required this.onAdd,
    required this.onDelete,
  });

  final StatusItem? status;
  final VoidCallback onAdd;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 145,
      margin: const EdgeInsets.only(right: 12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          if (status == null)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    KColors.purple.withOpacity(.18),
                    KColors.cyan.withOpacity(.16),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Icon(Icons.add_photo_alternate_outlined, size: 54),
              ),
            )
          else
            _StatusPreview(status: status!),
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                gradient: KColors.gradient,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(3),
              child: CircleAvatar(
                backgroundColor: Theme.of(context).cardColor,
                child: const Icon(Icons.person_rounded),
              ),
            ),
          ),
          Positioned(
            left: 54,
            top: 50,
            child: GestureDetector(
              onTap: onAdd,
              child: Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  gradient: KColors.gradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add_rounded, color: Colors.white),
              ),
            ),
          ),
          if (onDelete != null)
            Positioned(
              right: 6,
              top: 5,
              child: IconButton(
                tooltip: 'Supprimer',
                onPressed: onDelete,
                icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
              ),
            ),
          const Positioned(
            left: 12,
            right: 8,
            bottom: 14,
            child: Text(
              'Mon statut',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
                shadows: <Shadow>[Shadow(blurRadius: 6, color: Colors.black54)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactStatusCard extends StatelessWidget {
  const _ContactStatusCard({
    required this.name,
    required this.subtitle,
    required this.index,
  });

  final String name;
  final String subtitle;
  final int index;

  @override
  Widget build(BuildContext context) {
    final List<List<Color>> gradients = <List<Color>>[
      <Color>[const Color(0xFF171A29), const Color(0xFF394C7D)],
      <Color>[const Color(0xFF3A243D), const Color(0xFF9A506C)],
      <Color>[const Color(0xFF173D45), const Color(0xFF43A8A2)],
      <Color>[const Color(0xFF2C224F), const Color(0xFF6A32F2)],
      <Color>[const Color(0xFF303A2A), const Color(0xFF70914E)],
    ];
    final List<Color> colors = gradients[index % gradients.length];

    return Container(
      width: 145,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                gradient: KColors.gradient,
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 27,
                backgroundColor: Colors.black26,
                child: Text(
                  name.characters.first,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 10,
            bottom: 35,
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 10,
            bottom: 14,
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusThumb extends StatelessWidget {
  const _StatusThumb({required this.status});
  final StatusItem status;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 54,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: KColors.gradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: status.kind == StatusKind.image && status.image != null
          ? Image.memory(status.image!, fit: BoxFit.cover)
          : const Icon(Icons.text_fields_rounded, color: Colors.white),
    );
  }
}

class _StatusPreview extends StatelessWidget {
  const _StatusPreview({required this.status});
  final StatusItem status;

  @override
  Widget build(BuildContext context) {
    if (status.kind == StatusKind.image && status.image != null) {
      return Image.memory(status.image!, fit: BoxFit.cover);
    }

    final List<List<Color>> backgrounds = <List<Color>>[
      <Color>[KColors.purple, KColors.cyan],
      <Color>[const Color(0xFFEC407A), const Color(0xFFFF8A65)],
      <Color>[const Color(0xFF1565C0), const Color(0xFF26C6DA)],
      <Color>[const Color(0xFF512DA8), const Color(0xFF7E57C2)],
    ];
    final List<Color> colors = backgrounds[
        status.backgroundIndex % backgrounds.length];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        status.text ?? '',
        textAlign: TextAlign.center,
        maxLines: 5,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
