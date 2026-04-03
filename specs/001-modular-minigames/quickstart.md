# Quickstart & Setup: Modular Mini-Games

The workspace uses a micro-package structural pattern designed for independent Flutter feature modules.

## Prerequisites
- Flutter SDK (stable channel)
- Dart SDK
- [Melos](https://melos.invertase.dev/) (optional but recommended for multi-package management)

## Running the App
1. From the repository root, install dependencies for the core hub:
   lutter pub get
2. Install dependencies for the games/mr_white module:
   cd games/mr_white && flutter pub get
3. Run the generator for Riverpod and Hive:
   dart run build_runner build -d
4. Start the root hub application:
   lutter run

## Adding a New Game
1. Create a new folder under games/my_new_game.
2. Ensure you initialize a Flutter package: lutter create --template=package my_new_game.
3. Create lib/my_new_game_plugin.dart implementing GameDefinition from the contracts directory.
4. Export the plugin.
5. In lib/registry/application/providers.dart in the pp_core, import your new plugin and add it to the List<GameDefinition> availableGames Riverpod provider.
