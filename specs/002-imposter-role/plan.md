# Implementation Plan: Imposter Role

**Branch**: `002-imposter-role` | **Date**: March 29, 2026 | **Spec**: [Link](./spec.md)
**Input**: Feature specification from `/specs/002-imposter-role/spec.md`

## Summary

Add the related-word 'Imposter' subclass to the Mr. White mini-game mechanics and data layer. Introduces word pairs in the existing dictionary, alters the role distribution hook to allow custom imposter allocations, and rewires the survival win conditions logic at game end.

## Technical Context

**Language/Version**: Dart 3.x
**Primary Dependencies**: flutter_riverpod, go_router
**Storage**: Hive
**Testing**: flutter_test
**Target Platform**: WASM, Win32
**Project Type**: mobile-app / flutter modular plugin
**Performance Goals**: N/A
**Constraints**: Offline-capable Pass-and-Play
**Scale/Scope**: Local instance play for 4-20 players

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **UI/Business Logic Separation**: Yes, Riverpod controls the model separation cleanly (no raw logic inside widgets directly).
- **Core Package Principles**: The Imposter specific code is explicitly restricted to `games/mr_white/` maintaining architectural purity according to the principles document.
- **Coverage Expectation**: Standard 80% logic coverage goal per repository rules.

## Project Structure

### Documentation (this feature)

```text
specs/002-imposter-role/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
└── tasks.md             # Phase 2 output (/speckit.tasks command)
```

### Source Code (repository root)

```text
games/mr_white/
├── lib/
│   ├── data/
│   │   └── dictionary.dart     # Update static word dict format to paired sets.
│   ├── domain/
│   │   ├── models.dart         # Update enums/entities for the new role.
│   │   └── game_controller.dart# Update role distribution/win checks logic
│   └── presentation/
│       ├── setup_screen.dart   # Imposter count configuration UI
│       └── voting_screen.dart  # Win result condition formatting
```

**Structure Decision**: Since this modifies a standalone mini-game isolated from the Hub, all logic changes occur strictly within the `games/mr_white` isolated package context per the feature-driven constitution mandate.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| None      | N/A        | N/A |
