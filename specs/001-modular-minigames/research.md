# Phase 0: Research & Architecture Decisions

## Decision 1: Game Registration (Dependency Injection)

**Problem**: How do we register isolated mini-games into the main application without creating tight coupling?
**Decision**: We will use a plugin-based architecture powered by lutter_riverpod.
**Rationale**: Riverpod allows us to define a central List<GameDefinition> availableGamesProvider, which can be injected into the main Hub UI. The main pp_core will depend on the games/* packages solely at the plugin registration level. Each game exports a mr_white_plugin.dart which returns a class conforming to the GameDefinition interface.
**Alternatives considered**: 
- *Service Locators (get_it)*: Overridden by the user requirement to use Riverpod for DI.
- *Reflection / dart:mirrors*: Not supported in Flutter AoT compilation.

## Decision 2: Modular Routing

**Problem**: How do we navigate from the pp_core into an isolated games/* routing tree?
**Decision**: Use go_router with nested multi-module Route definitions.
**Rationale**: The GameDefinition interface will expose an entry GoRouter path and a sub-route list. When the core application starts, it registers the routes from all provided plugins. The go_router package handles deep linking organically from the root down to the mini-game.
**Alternatives considered**: 
- *AutoRoute*: Added dependencies, Riverpod works cleanly with go_router.
- *Navigator 1.0 (Push/Pop)*: Difficult to manage nested contexts cleanly without leaking UI code to the hub.

## Decision 3: Local Storage / Persistence

**Problem**: How to persist dictionaries and player score data offline?
**Decision**: hive.
**Rationale**: It is incredibly fast, purely offline, and synchronous which is perfect for rapid "Pass & Play" party game updates. Storage adapters will be isolated in the Data layer of the respective game packages. Riverpod will provide Hive box instances.
**Alternatives considered**: 
- *SharedPreferences*: Too limited for complex objects like dictionary setups or session histories.
- *SQLite / sqflite*: Unnecessary overhead for a simple MVP party game app.
