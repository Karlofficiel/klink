import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class CreateReminderScreen extends StatefulWidget {
  const CreateReminderScreen({super.key});

  @override
  State<CreateReminderScreen> createState() => _CreateReminderScreenState();
}

class _CreateReminderScreenState extends State<CreateReminderScreen> {
  final TextEditingController title = TextEditingController();
  final TextEditingController person = TextEditingController();
  final TextEditingController note = TextEditingController();
  DateTime date = DateTime.now();
  TimeOfDay time = TimeOfDay.now();
  bool notify = true;

  @override
  void dispose() {
    title.dispose();
    person.dispose();
    note.dispose();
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
            'Créer un rappel',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          GlassCard(
            child: Column(
              children: <Widget>[
                TextField(
                  controller: title,
                  decoration: const InputDecoration(
                    hintText: 'Titre',
                    prefixIcon: Icon(Icons.title_rounded),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: person,
                  decoration: const InputDecoration(
                    hintText: 'Contact / personne',
                    prefixIcon: Icon(Icons.person_rounded),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: note,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Note',
                    prefixIcon: Icon(Icons.notes_rounded),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_month_rounded),
                  title: const Text('Date'),
                  subtitle: Text('${date.day}/${date.month}/${date.year}'),
                  onTap: () async {
                    final DateTime? selected = await showDatePicker(
                      context: context,
                      initialDate: date,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                    );
                    if (selected != null) setState(() => date = selected);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.schedule_rounded),
                  title: const Text('Heure'),
                  subtitle: Text(time.format(context)),
                  onTap: () async {
                    final TimeOfDay? selected = await showTimePicker(
                      context: context,
                      initialTime: time,
                    );
                    if (selected != null) setState(() => time = selected);
                  },
                ),
                SwitchListTile(
                  value: notify,
                  onChanged: (bool value) => setState(() => notify = value),
                  title: const Text('Notification'),
                ),
                GradientButton(
                  label: 'Enregistrer',
                  onPressed: () {
                    if (title.text.trim().isEmpty) return;
                    context.read<AppStore>().addReminder(
                          ReminderItem(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            title: title.text.trim(),
                            person: person.text.trim().isEmpty
                                ? 'Personnel'
                                : person.text.trim(),
                            dateTime: DateTime(
                              date.year,
                              date.month,
                              date.day,
                              time.hour,
                              time.minute,
                            ),
                            note: note.text.trim(),
                            notify: notify,
                          ),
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
