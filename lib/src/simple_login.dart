import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'mock_app_state.dart';

class SimpleLogin extends StatelessWidget {
  const SimpleLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.video_library,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Bienvenido a YouTube Playlists',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Explora las playlists públicas del canal Flutter Dev.\n\nEsta es una versión simplificada que utiliza datos de muestra.',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                // Simple login - just mark as logged in
                context.read<MockAuthedUserPlaylists>().login();
                context.go('/');
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Ver Playlists'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Acerca de esta app'),
                    content: const Text(
                      'Esta aplicación muestra las playlists públicas del canal Flutter Dev de YouTube.\n\n'
                      'Para una versión completa con OAuth que muestre tus playlists personales, '
                      'se requiere configuración adicional de autenticación.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Entendido'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Más información'),
            ),
          ],
        ),
      ),
    );
  }
}