import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../domain/game_controller.dart';
import '../domain/models.dart';

class VotingScreen extends ConsumerWidget {
  const VotingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider);
    final isGameOver = gameState.currentPhase == GamePhase.gameOver;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(isGameOver ? 'RESULTS' : 'VOTING', style: GoogleFonts.bungee(color: Colors.white, fontSize: 26, letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: isGameOver
            ? null
            : IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => context.go('/'),
              ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isGameOver 
              ? [const Color(0xFF1E1E2C), const Color(0xFF2B2D42)] // Dark slate for results
              : [const Color(0xFFEF233C), const Color(0xFFD90429)], // Vibrant red for voting
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: isGameOver
                ? _buildResults(context, ref, gameState)
                : _buildVotingList(context, ref, gameState),
          ),
        ),
      ),
    );
  }

  Widget _buildVotingList(BuildContext context, WidgetRef ref, GameSession state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Column(
            children: [
               Text(
                'WHO IS THE IMPOSTER?',
                style: GoogleFonts.bungee(fontSize: 32, color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
               Text(
                'Discuss, argue, and eliminate a player!',
                style: GoogleFonts.fredoka(fontSize: 20, color: Colors.white70, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: state.players.length,
            itemBuilder: (context, index) {
              final player = state.players[index];
              if (player.status == PlayerStatus.eliminated) return const SizedBox.shrink();

              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  color: const Color(0xFFEDF2F4),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF8D99AE),
                      radius: 24,
                      child: const Icon(Icons.psychology, color: Colors.white, size: 28),
                    ),
                    title: Text(player.name, style: GoogleFonts.bungee(fontSize: 24, color: const Color(0xFF2B2D42))),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2B2D42),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      onPressed: () {
                        _showVoteConfirmation(context, ref, player);
                      },
                      child: Text('VOTE', style: GoogleFonts.bungee(fontSize: 18)),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildResults(BuildContext context, WidgetRef ref, GameSession state) {
    final activeMrWhite = state.players.where((p) => p.role == Role.mrWhite && p.status == PlayerStatus.active).length;
    final activeImposter = state.players.where((p) => p.role == Role.imposter && p.status == PlayerStatus.active).length;
    final activeCivilian = state.players.where((p) => p.role == Role.civilian && p.status == PlayerStatus.active).length;

    String winnerText = 'MR. WHITE WINS!';
    Color winnerColor = const Color(0xFFFF3366);

    if (activeMrWhite == 0) {
      if (activeImposter == 0) {
        winnerText = 'CIVILIANS WIN!';
        winnerColor = const Color(0xFF20BF55);
      } else if (activeImposter >= activeCivilian || activeCivilian == 0) {     
        winnerText = 'IMPOSTERS WIN!';
        winnerColor = const Color(0xFF9D4EDD);
      }
    }

    final mrWhites = state.players.where((p) => p.role == Role.mrWhite).map((p) => p.name).join(', ');
    final imposters = state.players.where((p) => p.role == Role.imposter).map((p) => p.name).join(', ');

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              decoration: BoxDecoration(
                color: winnerColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: winnerColor, width: 4),
              ),
              child: Column(
                children: [
                  const Icon(Icons.military_tech, size: 80, color: Colors.amberAccent),
                  const SizedBox(height: 16),
                  Text(
                    winnerText,
                    style: GoogleFonts.bungee(
                      fontSize: 36,
                      color: winnerColor,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Card(
              elevation: 12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              color: const Color(0xFFEDF2F4),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('SECRETS REVEALED', style: GoogleFonts.bungee(fontSize: 20, color: Colors.grey.shade600)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.people, color: Color(0xFF20BF55), size: 30),
                        const SizedBox(width: 12),
                        Text('Civilian:', style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                        const SizedBox(width: 8),
                        Expanded(child: Text(state.targetWord, style: GoogleFonts.fredoka(fontSize: 26, fontWeight: FontWeight.bold, color: const Color(0xFF2B2D42)))),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                      child: Divider(thickness: 2),
                    ),
                    if (state.customImposterCount > 0) ...[
                      Row(
                        children: [
                          const Icon(Icons.masks, color: Color(0xFF9D4EDD), size: 30),
                          const SizedBox(width: 12),
                          Text('Imposter:', style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(state.imposterWord, style: GoogleFonts.fredoka(fontSize: 26, fontWeight: FontWeight.bold, color: const Color(0xFF2B2D42)))),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Divider(thickness: 2),
                      ),
                    ],
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mr. White: ', style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.w600, color: const Color(0xFFFF3366))),
                        Expanded(child: Text(mrWhites.isEmpty ? 'None' : mrWhites, style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF2B2D42)))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (state.customImposterCount > 0)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Imposters: ', style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.w600, color: const Color(0xFF9D4EDD))),
                          Expanded(child: Text(imposters.isEmpty ? 'None' : imposters, style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF2B2D42)))),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                foregroundColor: const Color(0xFF2B2D42),
                padding: const EdgeInsets.symmetric(vertical: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 8,
              ),
              onPressed: () {
                 ref.read(gameControllerProvider.notifier).resetGame();
                 context.go('/mr_white');
              },
              child: Text('PLAY AGAIN', style: GoogleFonts.bungee(fontSize: 26)),
            ),
            const SizedBox(height: 16),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white70,
                padding: const EdgeInsets.symmetric(vertical: 16)
              ),
              onPressed: () {
                ref.read(gameControllerProvider.notifier).resetGame();
                context.go('/');
              },
              child: Text('QUIT TO MENU', style: GoogleFonts.fredoka(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _showVoteConfirmation(BuildContext context, WidgetRef ref, Player player) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFEDF2F4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        title: Text('SURE?', style: GoogleFonts.bungee(fontSize: 28, color: const Color(0xFF2B2D42)), textAlign: TextAlign.center),
        content: Text('Do you really want to kick out ${player.name}?', style: GoogleFonts.fredoka(fontSize: 22, color: Colors.grey.shade800), textAlign: TextAlign.center),    
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actionsPadding: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('CANCEL', style: GoogleFonts.bungee(color: Colors.grey, fontSize: 20)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD90429),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)
            ),       
            onPressed: () {
              Navigator.of(context).pop();
              _showRoleReveal(context, ref, player);
            },
            child: Text('KICK', style: GoogleFonts.bungee(fontSize: 20)),
          ),
        ],
      ),
    );
  }

  void _showRoleReveal(BuildContext context, WidgetRef ref, Player player) {    
    String roleName = '';
    Color roleColor = Colors.black;
    IconData roleIcon = Icons.person;

    switch (player.role) {
      case Role.civilian:
        roleName = 'Civilian';
        roleColor = const Color(0xFF20BF55);
        roleIcon = Icons.shield;
        break;
      case Role.mrWhite:
        roleName = 'Mr. White';
        roleColor = const Color(0xFFFF3366);
        roleIcon = Icons.search_off;
        break;
      case Role.imposter:
        roleName = 'Imposter';
        roleColor = const Color(0xFF9D4EDD);
        roleIcon = Icons.masks;
        break;
    }

    showDialog(
      barrierDismissible: false,
      barrierColor: Colors.black87,
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFEDF2F4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
          side: BorderSide(color: roleColor, width: 4)
        ),
        contentPadding: const EdgeInsets.all(40),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(roleIcon, size: 100, color: roleColor),
            const SizedBox(height: 32),
            Text(
              '${player.name} was a...',
              style: GoogleFonts.fredoka(fontSize: 24, color: Colors.grey.shade700, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              roleName.toUpperCase(),
              style: GoogleFonts.bungee(fontSize: 40, color: roleColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.only(bottom: 32),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2B2D42),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
            ),
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(gameControllerProvider.notifier).votePlayer(player.id);  
            },
            child: Text('CONTINUE', style: GoogleFonts.bungee(fontSize: 22)),
          ),
        ],
      ),
    );
  }
}
