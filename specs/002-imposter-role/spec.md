# Feature Specification: Imposter Role for Mr. White

**Feature Branch**: `002-imposter-role`
**Created**: March 29, 2026
**Status**: Draft
**Input**: User description: "add a new role that is the imposter, this role will get a word in the same theme of the word the civilians got, so the word database should be bigger"

## Clarifications

### Session 2026-03-29
- Q: How many Imposters should be assigned per game? → A: The setup screen configures everything. The total player count is modifiable, and each specific role count (Civilian, Mr. White, Imposter) can be incremented/decremented independently.
- Q: How does an Imposter win the game? → A: Undercover Faction (Independent) - The Imposter must survive to the end after Mr. White is eliminated (surviving amongst the civilians). A 3-way fight.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Configure and Distribute Roles (Priority: P1)

Players can start a game of Mr. White where some players are assigned the new 'Imposter' role alongside Civilians and Mr. White. The system provides a related word to the Imposter instead of the exact same word or a blank canvas.

**Why this priority**: Essential to testing if the new role correctly distributes and assigns the correct variations of words from the expanded database.

**Independent Test**: By playing a single pass-and-play setup phase, players can view their roles to verify someone received a "Civilian" word, someone received the "Imposter" related word, and someone received the "Mr. White" designation.

**Acceptance Scenarios**:

1. **Given** a group of players starting a game, **When** roles are distributed, **Then** at least one player gets the 'Imposter' role.
2. **Given** an Imposter player viewing their word, **When** they reveal it, **Then** it is a word thematically related to (but different from) the Civilian word.
3. **Given** the word database, **When** a new game round is generated, **Then** it pulls from a structured list containing paired words (e.g., Theme/Civilian Word/Imposter Word).

---

### User Story 2 - Imposter Gameplay & Voting (Priority: P1)

Players engage in discussion and voting, where the Imposter tries to blend in with the Civilians using their categorically similar word, while avoiding elimination.

**Why this priority**: The introduction of the Imposter changes the voting and discussion dynamics significantly.

**Independent Test**: Can be fully tested by playing a complete session through the voting phase and observing the game over conditions.

**Acceptance Scenarios**:

1. **Given** it's the voting phase, **When** players discuss their words, **Then** the Imposter's related word allows them to plausibly participate without immediately giving themselves away.
2. **Given** an Imposter is eliminated, **When** they are voted out, **Then** the remaining players are informed of their true role.
3. **Given** the game ends, **When** the results are displayed, **Then** the roles and exact words are clearly revealed (showing who was the Civilian, Imposter, and Mr. White).

### Edge Cases

- What happens when there are very few players (e.g., exactly 3 players)? Does an Imposter replace Mr. White, or can a 3-player game not support all 3 roles simultaneously?
- How does the system handle running out of unplayed word pairs during consecutive rounds?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST support a new core role called `Imposter`.
- **FR-002**: The word database MUST be expanded to include paired words (e.g., Word A and Word B) under the same theme, rather than single isolated words.
- **FR-003**: System MUST assign the primary word to `Civilians` and the secondary related word to the `Imposter(s)`.
- **FR-004**: System MUST allow modifying the total player count as well as the assignment count for every role (Mr. White, Imposter, Civilian) in the setup screen, allowing users to increment/decrement them freely before starting. System MUST ensure basic bounding math to keep the game valid (e.g. Total Players = Civilians + Imposters + Mr. Whites).
- **FR-005**: System MUST determine game over conditions factoring in the Imposter as an independent faction: Imposters win if they survive to the end after Mr. White is eliminated (battling down to the last player alongside Civilians). This is a 3-way faction fight.
- **FR-006**: Voting results and game over screens MUST properly attribute and reveal the Imposter status to players upon conclusion.

### Key Entities

- **Dictionary Source**: Modified entity structure that now returns a `WordPair` (or dictionary object with thematic pairs) rather than a simple string array.
- **GameSession**: Core tracking object that tracks how many of each role exist in the current game.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of game rounds assign the correct thematic word pair to Civilians and Imposters without leaking the exact same word.
- **SC-002**: No crashes or silent failures occur during the voting phase when a player with the Imposter role is eliminated.
- **SC-003**: Players are able to complete the role setup and distribution in the same amount of time as the previous version.

## Assumptions

- The existing offline Pass & Play architecture will be maintained; no networking is involved.
- The UI will need minor updates on the results screen to show what the Imposter's specific word was.
- Players have a minimum required count to support three different distinct roles (Civilian, Mr. White, Imposter) safely.
- The Imposter role is added to the Mr. White game specifically; this does not impact `mock_game`.
