# Tasks: Modular Mini-Games Hub & "Mr. White"

**Input**: Design documents from /specs/001-modular-minigames/
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/

**Tests**: 80% test coverage expectation set by constitution; however, specific test tasks omitted here as requested by default spec workflow unless TDD required. Testing approach outlined in plan.md.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: [ID] [P?] [Story] Description
- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic workspace structure.

- [X] T001 Initialize root Flutter project in . (the workspace root) and configure basic pubspec.yaml
- [X] T002 [P] Setup core dependencies (lutter_riverpod, go_router, hive) in root pubspec.yaml
- [X] T003 Generate the isolated games/mr_white/ and games/mock_game/ flutter packages with minimal pubspec.yaml
- [X] T004 [P] Create application theme definition in lib/core/theme/app_theme.dart
- [X] T005 [P] Create initial main entrypoint lib/main.dart wrapping the app in ProviderScope

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Define the interfaces that allow games to dynamically load into the root application.

- [X] T006 Define the GameDefinition abstract class in lib/registry/domain/game_registry.dart
- [X] T007 Create Riverpod provider vailableGamesProvider in lib/registry/application/providers.dart returning an empty List<GameDefinition>
- [X] T008 Setup GoRouter configuration in lib/core/router/app_router.dart preparing it to pull routes from the registry
- [X] T009 Update lib/main.dart to use MaterialApp.router connected to pp_router.dart

## Phase 3: User Story 1 - Browse and Select Mini-Games (Priority: P1)

**Goal**: Display a catalog of available mini-games.
**Independent Test**: The app launches and shows an empty catalog (or later populated via mock game), handling layout dynamically.

- [X] T010 [P] [US1] Build a reusable Game Card UI widget in lib/core/ui/game_card.dart
- [X] T011 [US1] Create the Hub Screen UI in lib/features/hub/presentation/hub_screen.dart displaying a grid of games sourced from vailableGamesProvider
- [X] T012 [US1] Define the Hub GoRoute for / in lib/core/router/app_router.dart pointing to HubScreen

## Phase 4: User Story 2 - Play "Mr. White" (Priority: P1)

**Goal**: Play the MVP flagship "Mr. White" game from entry to finish offline.
**Independent Test**: A full game of Mr. White runs from Setup to Voting.

- [X] T013 [P] [US2] Create data model Enums and Entities (GameSession, Player, GamePhases) in games/mr_white/lib/domain/models.dart
- [X] T014 [P] [US2] Create a static word dictionary data source in games/mr_white/lib/data/dictionary.dart
- [X] T015 [US2] Implement Riverpod Notifier for managing the game session state in games/mr_white/lib/domain/game_controller.dart
- [X] T016 [P] [US2] Create Setup Screen UI (player count/names) in games/mr_white/lib/presentation/setup_screen.dart
- [X] T017 [P] [US2] Create Role Distribution Screen in games/mr_white/lib/presentation/role_screen.dart (pass & reveal mechanic)
- [X] T018 [P] [US2] Create Voting/Results Screen in games/mr_white/lib/presentation/voting_screen.dart
- [X] T019 [US2] Bind screens together into sub-routes inside games/mr_white/lib/mr_white_plugin.dart returning a GameDefinition instance
- [X] T020 [US2] Update root project pubspec.yaml to depend on the mr_white path package
- [X] T021 [US2] Inject the MrWhitePlugin() into the vailableGamesProvider list in lib/registry/application/providers.dart

## Phase 5: User Story 3 - Expandability without Disruption (Priority: P2)

**Goal**: Prove the architecture allows adding new games without modifying the Hub UI or existing game source files.
**Independent Test**: App automatically dynamically displays the mock game upon injection.

- [X] T022 [P] [US3] Create MockGamePlugin returning a simple GameDefinition in games/mock_game/lib/mock_game_plugin.dart
- [X] T023 [P] [US3] Create a basic dummy entry screen in games/mock_game/lib/presentation/mock_entry_screen.dart
- [X] T024 [US3] Update root project pubspec.yaml to depend on the mock_game path package
- [X] T025 [US3] Inject the MockGamePlugin() into vailableGamesProvider in lib/registry/application/providers.dart

## Final Phase: Polish & Cross-Cutting Concerns

**Purpose**: Finalizing storage configuration and execution.

- [X] T026 Initialize Hive storage locally inside main() in lib/main.dart before 
unApp()
- [X] T027 Verify transitions maintain state by navigating from Mr. White session to Hub and back (if backgrounded)

## Dependencies & Execution Plan

- **Story Dependencies**: US1 -> US2 -> US3. 
- **Implementation Strategy**: Complete Phase 1 and 2 to establish the Riverpod Registry. Then implement Hub Screen (US1). It will be empty. Next, implement Mr. White (US2). The registry dynamically picks it up. Finally, implement Mock Game (US3) to validate decoupled scale limits.

---
