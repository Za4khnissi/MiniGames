import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../domain/game_controller.dart';
import '../domain/models.dart';

class RoleScreen extends ConsumerStatefulWidget {
  const RoleScreen({super.key});

  @override
  ConsumerState<RoleScreen> createState() => _RoleScreenState();
}

class _RoleScreenState extends ConsumerState<RoleScreen> with SingleTickerProviderStateMixin {
  int _currentPlayerIndex = 0;
  bool _isRevealed = false;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_isRevealed) return;
    setState(() => _isRevealed = true);
    _animationController.forward();
  }

  void _nextPlayer() {
    final game = ref.read(gameControllerProvider);
    if (_currentPlayerIndex < game.players.length - 1) {
      _animationController.reverse().then((_) {
        setState(() {
          _isRevealed = false;
          _currentPlayerIndex++;
        });
      });
    } else {
      ref.read(gameControllerProvider.notifier).startDiscussion();
      context.go('/mr_white/discussion');
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    if (game.players.isEmpty) return const Scaffold(body: Center(child: Text('No players')));

    final player = game.players[_currentPlayerIndex];
    final isMrWhite = player.role == Role.mrWhite;
    final isImposter = player.role == Role.imposter;

    String roleText = isMrWhite ? 'Mr. White!' : isImposter ? 'Imposter!' : 'Civilian';
    Color roleColor = isMrWhite ? const Color(0xFFFF3366) : isImposter ? const Color(0xFF9D4EDD) : const Color(0xFF20BF55);
    String subText = isMrWhite ? 'Blend in and find\nthe secret word!' : isImposter ? 'Hide!\nThe imposter word is\n${game.imposterWord}' : 'The secret word is:\n${game.targetWord}';

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Player Reveal', style: GoogleFonts.bungee(color: Colors.white, fontSize: 24, letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFF2B2D42),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2B2D42), Color(0xFF8D99AE)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Hand device to',
                  style: GoogleFonts.fredoka(fontSize: 24, color: Colors.white70, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Text(
                  player.name,
                  style: GoogleFonts.bungee(fontSize: 42, color: Colors.amberAccent, letterSpacing: 2),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: _flipCard,
                  child: AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      final angle = _animation.value * pi;
                      final isFrontVisible = angle <= pi / 2;
                      
                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateY(angle),
                        child: isFrontVisible
                            ? _buildCardFront()
                            : Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(pi),
                                child: _buildCardBack(roleText, subText, roleColor),
                              ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 48),
                AnimatedOpacity(
                  opacity: _isRevealed ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 400),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amberAccent,
                      foregroundColor: const Color(0xFF2B2D42),
                      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 8,
                    ),
                    onPressed: _isRevealed ? _nextPlayer : null,
                    child: Text(
                      _currentPlayerIndex < game.players.length - 1 ? 'Hide & Pass' : 'Start Game',
                      style: GoogleFonts.bungee(fontSize: 22),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardFront() {
    return Container(
      width: 280,
      height: 380,
      decoration: BoxDecoration(
        color: const Color(0xFFEF233C),
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, 10))],
        border: Border.all(color: Colors.white30, width: 4),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.touch_app, size: 80, color: Colors.white),
            const SizedBox(height: 20),
            Text('TAP TO\nREVEAL', 
              style: GoogleFonts.bungee(fontSize: 32, color: Colors.white, height: 1.2),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(String role, String sub, Color bgColor) {
    return Container(
      width: 280,
      height: 380,
      decoration: BoxDecoration(
        color: const Color(0xFFEDF2F4),
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, 10))],
        border: Border.all(color: bgColor, width: 6),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            role.toUpperCase(),
            style: GoogleFonts.bungee(fontSize: 36, color: bgColor, height: 1.1),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            decoration: BoxDecoration(
              color: bgColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              sub,
              style: GoogleFonts.fredoka(fontSize: 22, color: const Color(0xFF2B2D42), fontWeight: FontWeight.w600, height: 1.3),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
