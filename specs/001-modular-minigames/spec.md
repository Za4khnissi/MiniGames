# Feature Specification: Modular Mini-Games Hub & "Mr. White"

**Feature Branch**: 01-modular-minigames
**Created**: 2026-03-29
**Status**: Draft
**Input**: User description: I want to build a modular Flutter app that contains a collection of mini‑games to play with friends...

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Browse and Select Mini-Games (Priority: P1)
As a party host, I want to view a catalog of available mini-games (with names, descriptions, and icons) so that my friends and I can choose a game to play.

**Why this priority**: Essential core loop; without it, games cannot be accessed.

**Independent Test**: Can be fully tested by launching the app and verifying the registry correctly lists the loaded mini-games (e.g., "Mr. White").

**Acceptance Scenarios**:
1. **Given** the app is launched, **When** the user views the main menu, **Then** a list/grid of available mini-games is displayed.
2. **Given** a game is selected, **When** the user taps the pre-game lobby/entry widget, **Then** the app transitions smoothly into that specific mini-game's flow.

### User Story 2 - Play "Mr. White" (Priority: P1)
As a player, I want to play the social deduction game "Mr. White" with my friends, where we receive secret words and try to deduce who is Mr. White.

**Why this priority**: It is the flagship MVP game proving the modular architecture.

**Independent Test**: Can be fully tested by starting a "Mr. White" session, assigning roles, discussing, and voting to a win/loss state.

**Acceptance Scenarios**:
1. **Given** a new session of Mr. White, **When** players are assigned roles, **Then** Civilians receive a target word, and Mr. White receives nothing.
2. **Given** the voting phase, **When** players vote out a participant, **Then** the game reveals if Mr. White was caught or if Civilians eliminated an innocent.

### User Story 3 - Expandability without Disruption (Priority: P2)
As a platform owner, I want new mini-games to be seamlessly discovered by the app's registry without altering the core navigation or existing games.

**Why this priority**: Defines the scalable business requirement for long-term growth.

**Independent Test**: Testable by adding a mock game module to the registry configuration and verifying it appears in the UI without modifying core logic.

**Acceptance Scenarios**:
1. **Given** a new game module is registered, **When** the app is compiled and run, **Then** it automatically appears in the hub without touching hub UI code.

### Edge Cases
- What happens if a selected mini-game fails to load or crashes? (Should gracefully return to the hub)
- What happens if a game session is interrupted (e.g., app backgrounded)? (State recovery or graceful exit)
- How does the system handle an insufficient number of players for a specific game?

## Requirements *(mandatory)*

### Functional Requirements

**App Hub & Navigation**
- **FR-001**: System MUST display a central hub loaded dynamically from a Game Registry.
- **FR-002**: System MUST transition users from the hub into a self-contained mini-game entry point.
- **FR-003**: System MUST allow users to exit a mini-game and return cleanly to the central hub, resetting the game's ephemeral state.

**Modular Architecture (Business Capability)**
- **FR-004**: System MUST support independent integration of mini-games such that adding a new game (e.g., Truth or Dare) requires zero changes to the internal logic of existing games.

**First Game: Mr. White**
- **FR-005**: System MUST play the "Mr. White" game using a "Pass & Play" model on a single device, requiring no backend or networking (offline-first).
- **FR-006**: System MUST guide players through the strict phases of Mr. White: Setup (player count/names), Role Distribution, Discussion phase, and Voting/Resolution.
- **FR-007**: System MUST provide a dictionary of words for the Mr. White game to assign to Civilians.

### Key Entities 
- **Game Definition**: Represents a playable component (attributes: ID, Name, Description, Icon, Route/Entry point).
- **Game Session**: The active instance of a played game (attributes: Players, Current Phase, Scores).
- **Player**: Represents a participant in the current session (attributes: Name, Role, Score).

## Success Criteria *(mandatory)*

### Measurable Outcomes
- **SC-001**: Adding a boilerplate new mini-game to the registry takes a developer less than 15 minutes.
- **SC-002**: Users can launch the app and start a round of any game in under 3 taps.
- **SC-003**: The app maintains 60 FPS during navigation transitions between the core hub and mini-games.
- **SC-004**: The compilation of the main app relies solely on the registry interfaces, enforcing strict decoupling.

## Assumptions
- **Target Audience**: Casual groups of friends looking for party games.
- **Monetization**: No accounts, paywalls, or ads are required for the MVP. Focus is on friction-less onboarding.
- **Technical Deliverables**: The complex architectural diagrams, folder structures, BLoC setups, and Dart Interfaces requested in the prompt operate at a level of "HOW" to implement. Per our specification rules, they will not be written in this document, but will instead be strictly defined in the subsequent Design/Plan phase.

