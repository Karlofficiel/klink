import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import '../../main/screens/main_shell.dart';
import 'signup_step1_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: KarlinkBackground(
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(30, 28, 30, 30),
                  children: <Widget>[
                    const Center(child: KarlinkAuthLogo(compact: true)),
                    const SizedBox(height: 62),
                    Text(
                      'Bon retour',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Connectez-vous pour continuer\navec votre communauté Karlink.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 26),
                    const TextField(
                      decoration: InputDecoration(
                        hintText: 'Email ou numéro de téléphone',
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),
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
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text('Mot de passe oublié ?'),
                      ),
                    ),
                    const SizedBox(height: 6),
                    GradientButton(
                      label: 'Se connecter  →',
                      onPressed: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const MainShell(),
                        ),
                        (Route<dynamic> route) => false,
                      ),
                    ),
                    const SizedBox(height: 26),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const SignupStep1Screen(),
                        ),
                      ),
                      child: const Text("Pas encore de compte ? S’inscrire"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
