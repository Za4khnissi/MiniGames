import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../domain/game_controller.dart';

class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key});

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  final List<TextEditingController> _controllers = [];

  int _civilianCount = 2;
  int _mrWhiteCount = 1;
  int _imposterCount = 1;

  int get _totalPlayers => _civilianCount + _mrWhiteCount + _imposterCount;     

  @override
  void initState() {
    super.initState();
    _syncControllers();
  }

  void _syncControllers() {
    while (_controllers.length < _totalPlayers) {
      _controllers.add(TextEditingController(text: 'Player ${_controllers.length + 1}'));
    }
    while (_controllers.length > _totalPlayers) {
      _controllers.removeLast().dispose();
    }
  }

  void _updateRoleCount(int delta, String role) {
    setState(() {
      int prevCiv = _civilianCount;
      int prevMrW = _mrWhiteCount;
      int prevImp = _imposterCount;

      if (role == 'civilian') {
        if (_civilianCount + delta >= 1) _civilianCount += delta;
      } else if (role == 'mrWhite') {
        if (_mrWhiteCount + delta >= 0) _mrWhiteCount += delta;
      } else if (role == 'imposter') {
        if (_imposterCount + delta >= 0) _imposterCount += delta;
      }

      if (_totalPlayers < 3 || (_mrWhiteCount == 0 && _imposterCount == 0)) {
        _civilianCount = prevCiv;
        _mrWhiteCount = prevMrW;
        _imposterCount = prevImp;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_totalPlayers < 3 ? 'At least 3 players required' : 'Need at least one Mr. White or Imposter!', style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, fontSize: 16)),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
        );
      } else {
        _syncControllers();
      }
    });
  }

  void _startGame() {
    final names = _controllers.map((c) => c.text.trim()).where((n) => n.isNotEmpty).toList();
    if (names.length < _totalPlayers) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Please fill in all player names', style: GoogleFonts.fredoka(fontWeight: FontWeight.bold, fontSize: 16)),
            backgroundColor: Colors.orangeAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),       
      );
      return;
    }

    ref.read(gameControllerProvider.notifier).setupGame(
      playerNames: names,
      civilianCount: _civilianCount,
      mrWhiteCount: _mrWhiteCount,
      imposterCount: _imposterCount,
    );
    context.go('/mr_white/roles');
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _buildRoleCounter(String title, int count, String roleKey, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.bungee(fontSize: 18, color: const Color(0xFF2B2D42))),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle),
                  iconSize: 28,
                  color: count > (roleKey == 'civilian' ? 1 : 0) ? iconColor.withOpacity(0.8) : Colors.grey.shade300,
                  onPressed: count > (roleKey == 'civilian' ? 1 : 0) ? () => _updateRoleCount(-1, roleKey) : null,
                ),
                SizedBox(
                  width: 30,
                  child: Text(
                    count.toString(), 
                    style: GoogleFonts.fredoka(fontSize: 24, fontWeight: FontWeight.bold, color: iconColor), 
                    textAlign: TextAlign.center
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle),
                  iconSize: 28,
                  color: iconColor,
                  onPressed: () => _updateRoleCount(1, roleKey),
                ),
              ],
            )
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('SETUP', style: GoogleFonts.bungee(fontSize: 28, color: Colors.white, letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF8D99AE), Color(0xFFEDF2F4)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Card(
                          elevation: 10,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              children: [
                                Text('ROLES', style: GoogleFonts.bungee(fontSize: 24, color: const Color(0xFFD90429))),
                                const Divider(height: 30, thickness: 2),
                                _buildRoleCounter('Civilians', _civilianCount, 'civilian', const Color(0xFF20BF55)), 
                                _buildRoleCounter('Mr. White', _mrWhiteCount, 'mrWhite', const Color(0xFFFF3366)),   
                                _buildRoleCounter('Imposters', _imposterCount, 'imposter', const Color(0xFF9D4EDD)), 
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 12.0),
                                  child: Divider(thickness: 2),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('TOTAL PLAYERS:', style: GoogleFonts.bungee(fontSize: 18, color: const Color(0xFF2B2D42))),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF2B2D42),
                                        borderRadius: BorderRadius.circular(20)
                                      ),
                                      child: Text('$_totalPlayers', style: GoogleFonts.fredoka(fontWeight: FontWeight.w900, fontSize: 24, color: Colors.white)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 24.0, bottom: 12.0, top: 16.0),
                        child: Text('PLAYERS', style: GoogleFonts.bungee(fontSize: 24, color: const Color(0xFF2B2D42))),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: TextField(
                                controller: _controllers[index],
                                style: GoogleFonts.fredoka(fontSize: 18, fontWeight: FontWeight.w500),
                                decoration: InputDecoration(
                                  labelText: 'Player ${index + 1}',
                                  labelStyle: GoogleFonts.fredoka(color: Colors.grey.shade600),
                                  filled: true,
                                  fillColor: Colors.white,
                                  prefixIcon: const Icon(Icons.face, color: Color(0xFF8D99AE)),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(vertical: 20),
                                ),
                              ),
                            );
                          },
                          childCount: _controllers.length,
                        ),
                      ),
                    ),
                    // Adding simple bottom padding so the last item isn't blocked by the big button
                    const SliverToBoxAdapter(child: SizedBox(height: 100)),
                  ],
                ),
              ),
              Container(
                color: const Color(0xFFEDF2F4),
                padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).padding.bottom + 16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD90429),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 65),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 8,
                  ),
                  onPressed: _startGame,
                  child: Text('LET\'S GO!', style: GoogleFonts.bungee(fontSize: 28, letterSpacing: 2)),  
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
