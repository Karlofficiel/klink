import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import 'archived_screen.dart';
import 'chat_screen.dart';

class DiscussionsScreen extends StatefulWidget {
  const DiscussionsScreen({super.key});

  @override
  State<DiscussionsScreen> createState() => _DiscussionsScreenState();
}

class _DiscussionsScreenState extends State<DiscussionsScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final AppStore store = context.watch<AppStore>();
    final String q = query.trim().toLowerCase();
    final List<Conversation> items = store.active.where((Conversation c) {
      return q.isEmpty ||
          c.name.toLowerCase().contains(q) ||
          c.message.toLowerCase().contains(q);
    }).toList();

    return KarlinkBackground(
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 100),
              children: <Widget>[
                const Center(child: KarlinkLogo(compact: true)),
                const SizedBox(height: 18),
                Text(
                  'Discussions',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 14),
                TextField(
                  onChanged: (String v) => setState(() => query = v),
                  decoration: const InputDecoration(
                    hintText: 'Rechercher en temps réel',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                GlassCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: const Icon(Icons.inventory_2_outlined),
                    title: Text('Archivées (${store.archived.length})'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => const ArchivedScreen(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                for (final Conversation c in items)
                  _ProfessionalSwipeConversation(conversation: c),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfessionalSwipeConversation extends StatelessWidget {
  const _ProfessionalSwipeConversation({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final AppStore store = context.read<AppStore>();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Slidable(
        key: ValueKey<String>(conversation.id),
        startActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: .54,
          children: <Widget>[
            SlidableAction(
              onPressed: (_) => store.markConversationUnread(conversation.id),
              backgroundColor: const Color(0xFF25C86F),
              foregroundColor: Colors.white,
              icon: Icons.mark_chat_unread_rounded,
              label: 'Non lu',
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(18),
              ),
            ),
            SlidableAction(
              onPressed: (_) => store.togglePinConversation(conversation.id),
              backgroundColor: const Color(0xFF55565B),
              foregroundColor: Colors.white,
              icon: conversation.pinned
                  ? Icons.push_pin_outlined
                  : Icons.push_pin_rounded,
              label: conversation.pinned ? 'Désépingler' : 'Épingler',
            ),
          ],
        ),
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: .78,
          children: <Widget>[
            SlidableAction(
              onPressed: (_) => store.archive(conversation.id),
              backgroundColor: const Color(0xFF4B65D4),
              foregroundColor: Colors.white,
              icon: Icons.archive_rounded,
              label: 'Archiver',
            ),
            SlidableAction(
              onPressed: (_) => store.toggleBlockConversation(conversation.id),
              backgroundColor: const Color(0xFFF5A623),
              foregroundColor: Colors.white,
              icon: conversation.blocked
                  ? Icons.lock_open_rounded
                  : Icons.block_rounded,
              label: conversation.blocked ? 'Débloquer' : 'Bloquer',
            ),
            SlidableAction(
              onPressed: (_) => _confirmDelete(context, store),
              backgroundColor: const Color(0xFFE64646),
              foregroundColor: Colors.white,
              icon: Icons.delete_rounded,
              label: 'Supprimer',
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(18),
              ),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          leading: CircleAvatar(
            radius: 28,
            child: conversation.group
                ? const Icon(Icons.groups_rounded)
                : Text(conversation.name.characters.first),
          ),
          title: Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        conversation.name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    if (conversation.pinned) ...<Widget>[
                      const SizedBox(width: 5),
                      const Icon(Icons.push_pin_rounded, size: 16),
                    ],
                  ],
                ),
              ),
              Text(
                conversation.time,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          subtitle: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  conversation.blocked
                      ? 'Utilisateur bloqué'
                      : conversation.message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (conversation.unread > 0)
                CircleAvatar(
                  radius: 11,
                  child: Text(
                    '${conversation.unread}',
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
            ],
          ),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => ChatScreen(conversation: conversation),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, AppStore store) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Supprimer la discussion ?'),
        content: Text(
          'La discussion avec ${conversation.name} sera supprimée de cet appareil.',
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
    if (confirmed == true) store.deleteConversation(conversation.id);
  }
}
