import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../main/screens/main_shell.dart';
import 'login_screen.dart';

class SignupStep2Screen extends StatefulWidget {
  const SignupStep2Screen({super.key});

  @override
  State<SignupStep2Screen> createState() => _SignupStep2ScreenState();
}

class _SignupStep2ScreenState extends State<SignupStep2Screen> {
  bool accepted = false;
  bool obscure = true;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: KarlinkBackground(
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(30, 22, 30, 30),
                  children: <Widget>[
                    const Center(child: KarlinkAuthLogo(compact: true)),
                    const SizedBox(height: 46),
                    Text(
                      'Créer un compte',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Finalisez votre inscription\nen deux étapes.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 22),
                    const Row(
                      children: <Widget>[
                        Text('Étape 2 sur 2'),
                        Spacer(),
                        Text('100 %'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(value: 1, minHeight: 9),
                    const SizedBox(height: 22),
                    TextField(
                      obscureText: obscure,
                      decoration: InputDecoration(
                        hintText: 'Mot de passe',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => obscure = !obscure),
                          icon: Icon(
                            obscure
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const TextField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'Email (optionnel)',
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                      ),
                    ),
                    CheckboxListTile(
                      value: accepted,
                      onChanged: (bool? v) =>
                          setState(() => accepted = v ?? false),
                      title: const Text(
                        "J’accepte les conditions d’utilisation et la politique de confidentialité.",
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: 8),
                    GradientButton(
                      label: 'Créer mon compte  →',
                      onPressed: accepted
                          ? () => Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => const MainShell(),
                                ),
                                (Route<dynamic> route) => false,
                              )
                          : null,
                    ),
                    const SizedBox(height: 22),
                    TextButton(
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const LoginScreen(),
                        ),
                      ),
                      child: const Text('Déjà un compte ? Se connecter'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
