import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';
import 'create_reminder_screen.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppStore store = context.watch<AppStore>();
    return KarlinkPage(
      maxWidth: 520,
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Center(child: KarlinkLogo(compact: true)),
          const SizedBox(height: 18),
          Text(
            'Rappels',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const Text('Ne laissez plus rien passer.'),
          const SizedBox(height: 18),
          for (final ReminderItem reminder in store.reminders)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(child: Text(reminder.title[0])),
                  title: Text(
                    reminder.title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text('${reminder.person}\n${reminder.note}'),
                  trailing: Icon(
                    reminder.notify
                        ? Icons.notifications_active_rounded
                        : Icons.notifications_off_outlined,
                  ),
                ),
              ),
            ),
          GradientButton(
            label: 'Créer un rappel',
            icon: Icons.add_rounded,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => const CreateReminderScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
