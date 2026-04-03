# Tasks: Imposter Role

**Input**: Design documents from `/specs/002-imposter-role/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, quickstart.md

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

*(No general project setup needed as this is an inline feature addition).*

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core data models and dictionary updates that MUST be complete before user stories.

- [x] T001 Create `WordThemes` model and update `Role` enum with `imposter` in `games/mr_white/lib/domain/models.dart`
- [x] T002 Update `GameSession` to track `imposterWord` and custom role counts (`customCivilianCount`, `customMrWhiteCount`, `customImposterCount`) in `games/mr_white/lib/domain/models.dart`
- [x] T003 Update `Dictionary` data source to use `WordThemes` sets in `games/mr_white/lib/data/dictionary.dart`

## Phase 3: User Story 1 - Configure and Distribute Roles (Priority: P1) 🎯 MVP

**Goal**: Players can start a game where some are assigned the Imposter role, and the system provides a related word instead of a blank canvas or the same word.

**Independent Test**: Play a single pass-and-play setup phase; verify at least one player gets the 'Imposter' role and their word is thematically related to the Civilian word.

### Implementation for User Story 1

- [x] T004 [US1] Add UI controls to freely modify total player count and increment/decrement individual counts for each role (Civilian, Mr. White, Imposter) in `games/mr_white/lib/presentation/setup_screen.dart`, including bounding math.
- [x] T005 [US1] Update role distribution logic to assign all roles based on the new explicit custom counts.
- [x] T006 [US1] Update word assignment logic to populate both `targetWord` and `imposterWord` on the `GameSession` via `WordThemes`.

**Checkpoint**: The game can be started with custom Imposter counts, and roles/words are correctly distributed.       

---

## Phase 4: User Story 2 - Imposter Gameplay & Voting (Priority: P1)

**Goal**: Imposters can participate using their categorically similar word, and game over conditions properly account for their survival as a 3rd faction.

**Independent Test**: Play a complete session through the voting phase to trigger a game over and observe the results attribution.

### Implementation for User Story 2

- [x] T007 [US2] Update game-over evaluation logic to check for the Imposter survival (3-way faction win condition) in `games/mr_white/lib/domain/game_controller.dart`
- [x] T008 [US2] Display exact role breakdown and the Imposter's specific word on the results in `games/mr_white/lib/presentation/voting_screen.dart`
- [x] T008a [US2] Update mid-game voting UI in `games/mr_white/lib/presentation/voting_screen.dart` to display an immediate alert/reveal of a player's true role (Imposter/Civilian/Mr. White) when they are voted out.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Improvements and validations

- [x] T009 Verify 80% logic test coverage for new `GameController` win/distribution conditions
- [x] T010 Code cleanup and review against constitution constraints

---

## Dependencies & Execution Order

### Phase Dependencies

- **Foundational (Phase 2)**: Starts first. BLOCKS all user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational completion.
- **User Story 2 (Phase 4)**: Depends on User Story 1 (requires role distribution to evaluate end game).

### Parallel Opportunities

- Model updates (T001, T002) and Dictionary updates (T003) can be performed synchronously as they don't depend on each other until implementation phases.
