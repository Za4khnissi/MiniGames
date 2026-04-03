# Research: Imposter Role

## Clarifications Resolved
- **Imposter Count**: Set via configuration in the Setup screen, giving players full control.
- **Game Over Conditions**: The Imposter functions as an independent "Undercover Faction" that must survive until the end against both Civilians and Mr. White.

## Approach chosen
- **Data Model Variation**: We need to convert the game's simple static word array into a paired data structure for themes representing `[Theme, CivilianWord, ImposterWord]`.
- **UI Update**: `SetupScreen` requires integer increment/decrement fields for the Imposter count, similar to assigning players.
- **State Logic Update**: The `GameController` must handle tracking individual Imposter players and their specific word payload. The game over conditions will evaluate the three-faction standing to declare a winner.