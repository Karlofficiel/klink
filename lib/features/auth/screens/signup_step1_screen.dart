import 'package:flutter/material.dart';
import '../../../shared/widgets/karlink_widgets.dart';
import 'login_screen.dart';
import 'signup_step2_screen.dart';

class SignupStep1Screen extends StatelessWidget {
  const SignupStep1Screen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: KarlinkBackground(
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(30, 24, 30, 30),
                  children: <Widget>[
                    const Center(child: KarlinkAuthLogo(compact: true)),
                    const SizedBox(height: 54),
                    Text(
                      'Créer un compte',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Commencez votre inscription\nen deux étapes.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    const Row(
                      children: <Widget>[
                        Text('Étape 1 sur 2'),
                        Spacer(),
                        Text('50 %'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(value: 0.5, minHeight: 9),
                    const SizedBox(height: 24),
                    const TextField(
                      decoration: InputDecoration(
                        hintText: 'Nom complet',
                        prefixIcon: Icon(Icons.person_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const TextField(
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: 'Numéro de téléphone',
                        prefixIcon: Icon(Icons.phone_rounded),
                      ),
                    ),
                    const SizedBox(height: 28),
                    GradientButton(
                      label: 'Continuer  →',
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const SignupStep2Screen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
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
