import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/state/app_store.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../../shared/widgets/page_shell.dart';

class CreateTextStatusScreen extends StatefulWidget {
  const CreateTextStatusScreen({super.key});

  @override
  State<CreateTextStatusScreen> createState() => _CreateTextStatusScreenState();
}

class _CreateTextStatusScreenState extends State<CreateTextStatusScreen> {
  final TextEditingController controller = TextEditingController();
  int backgroundIndex = 0;

  static const List<List<Color>> backgrounds = <List<Color>>[
    <Color>[KColors.purple, KColors.cyan],
    <Color>[Color(0xFFEC407A), Color(0xFFFF8A65)],
    <Color>[Color(0xFF1565C0), Color(0xFF26C6DA)],
    <Color>[Color(0xFF512DA8), Color(0xFF7E57C2)],
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = backgrounds[backgroundIndex];

    return KarlinkPage(
      maxWidth: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const KarlinkBackHeader(),
          const SizedBox(height: 20),
          Text(
            'Statut texte',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 360,
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Center(
              child: TextField(
                controller: controller,
                autofocus: true,
                maxLength: 220,
                maxLines: null,
                textAlign: TextAlign.center,
                onChanged: (_) => setState(() {}),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                ),
                decoration: const InputDecoration(
                  counterStyle: TextStyle(color: Colors.white70),
                  hintText: 'Écrivez votre statut...',
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  fillColor: Colors.transparent,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              const Text(
                'Fond',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(width: 12),
              for (int i = 0; i < backgrounds.length; i++) ...<Widget>[
                GestureDetector(
                  onTap: () => setState(() => backgroundIndex = i),
                  child: Container(
                    width: 38,
                    height: 38,
                    margin: const EdgeInsets.only(right: 9),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: backgrounds[i]),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: backgroundIndex == i
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 20),
          GradientButton(
            label: 'Publier le statut',
            icon: Icons.send_rounded,
            onPressed: controller.text.trim().isEmpty
                ? null
                : () {
                    context.read<AppStore>().addTextStatus(
                          controller.text,
                          backgroundIndex: backgroundIndex,
                        );
                    Navigator.pop(context);
                  },
          ),
          const SizedBox(height: 8),
          Text(
            'Ce statut disparaîtra automatiquement 24 heures après sa publication.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
