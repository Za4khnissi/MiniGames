# Data Models: Imposter Role

## Entity Changes

### `Role` Enum
```dart
enum Role {
  civilian,
  mrWhite,
  imposter, // NEW
}
```

### `WordPair` Structure
Instead of pulling a random `String` from `Dictionary`, the system will load a related cluster.
```dart
class WordThemes {
  final String theme; // e.g., "Technology"
  final String primaryWord; // "Smartphone"
  final String imposterWord; // "Tablet"
  
  WordThemes({required this.theme, required this.primaryWord, required this.imposterWord});
}
```

### `GameSession` Updates
`GameSession` needs to hold both words to track them properly.
```dart
class GameSession {
   ...
   final String targetWord; // The civilian word
   final String imposterWord; // NEW: The specific related word for the imposter
   final int customCivilianCount; // NEW: Explicit civilian count
   final int customMrWhiteCount; // NEW: Explicit mr white count
   final int customImposterCount; // Tracking the setup configurations
}
```