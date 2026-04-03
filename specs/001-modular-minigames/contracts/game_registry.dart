// C:\Users\zkhni\OneDrive\Desktop\Projects\specs\001-modular-minigames\contracts\game_registry.dart

import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

/// The strict interface that every mini-game package MUST implement
/// to be consumed dynamically by the central Hub.
abstract class GameDefinition {
  /// The unique identifier of the mini-game. Must not collide.
  String get id;

  /// The human-readable name of the mini-game.
  String get name;

  /// A short description of the game to show in the hub lobby.
  String get description;

  /// The icon representing the mini-game in the hub grid.
  IconData get icon;

  /// Returns the GoRoute detailing how to enter the mini-game.
  /// Example:
  /// GoRoute(
  ///   path: '/game/',
  ///   builder: (context, state) => const MrWhiteEntryScreen(),
  /// )
  GoRoute get entryRoute;
  
  /// Provides any sub-routes necessary for the module.
  List<GoRoute> get subRoutes => [];
}
