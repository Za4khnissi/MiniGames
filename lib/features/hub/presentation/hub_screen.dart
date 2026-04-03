import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../registry/application/providers.dart';
import '../../../core/ui/game_card.dart';

class HubScreen extends ConsumerWidget {
  const HubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = ref.watch(availableGamesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini-Games Hub'),
      ),
      body: games.isEmpty
          ? const Center(
              child: Text(
                'No games loaded yet.\nInject plugins to see them here!',
                textAlign: TextAlign.center,
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: games.length,
              itemBuilder: (context, index) {
                final game = games[index];
                return GameCard(
                  title: game.name,
                  description: game.description,
                  icon: game.icon,
                  onTap: () {
                    context.go(game.entryRoute.path);
                  },
                );
              },
            ),
    );
  }
}
