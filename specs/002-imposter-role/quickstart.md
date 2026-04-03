# Quickstart: Imposter Role (Mr. White)

## Development Setup

The Imposter role requires expanding the offline game dictionary and tuning the Riverpod controller setup hooks to assign new rules.

1.  Navigate into the workspace: `cd games/mr_white`
2.  Review changes to `lib/domain/models.dart` introducing the `WordThemes` objects and the new Enum role variants.
3.  Implement the UI incrementers toggling `customImposterCount` inside `SetupScreen` before launching `/mr_white/roles`.
4.  Once state management is wired, evaluate the independent 3-way survival conditions within the `GameController`'s `votePlayer` tracking phase.