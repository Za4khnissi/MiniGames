# Phase 1: Data Model & Contracts

## Core Entities

### GameDefinition
The immutable registry entry for each mini-game.
- id (String): Unique identifier of the game (e.g., 'mr_white').
- 
ame (String): Display name in the Hub.
- description (String): Short text describing the premise.
- iconPath (String): Asset path or icon data for the Hub UI.
- entryRouteInfo (GoRoute): The route configuration exposed by the game.

### (Mr. White) GameSession
The active instance/state of the "Mr. White" game.
- sessionId (String): Identifier.
- players (List<Player>): The participants.
- currentPhase (GamePhase Enum): [setup, roleDistribution, discussion, voting, gameOver]
- 	argetWord (String): The secret word given to civilians.

### (Mr. White) Player
Participant record.
- id (String): Unique UUID.
- 
ame (String): Player name typed in setup.
- ole (Role Enum): [civilian, mrWhite]
- status (PlayerStatus Enum): [active, eliminated]
- score (Int): Lifetime score.

