<!--
Sync Impact Report:
- Version change: 1.0.0 -> 2.0.0
- Modified principles: II. Architecture, III. State Management, V. Testing Requirements. Complete replacement of BLoC pattern with Riverpod to match the existing codebase. Fixed formatting typos.
- Added sections: N/A
- Removed sections: N/A
- Templates requiring updates:
  - ✅ .specify/templates/plan-template.md
  - ✅ .specify/templates/spec-template.md
  - ✅ .specify/templates/tasks-template.md
- Follow-up TODOs: None
-->
# Modular Mini-Games Constitution

## Core Principles

### I. Code Style & Formatting
- **Dart Style Rules**: All code MUST strictly adhere to the official dart format guidelines. Lines MUST NOT exceed 80 characters unless explicitly justified.
- **Naming Conventions**:
  - Classes, Enums, and Typedefs: PascalCase.
  - Variables, Methods, and Parameters: camelCase.
  - Files and Directories: snake_case.
  - Private variables/methods: Prefix with _.
- **Folder Structure**: Feature-driven folder structure is MANDATORY (lib/features/feature_name/...). Core utilities go in lib/core/....
- **Widget Organization**: Large widgets MUST be broken down into smaller, reusable composed widgets instead of helper methods returning Widgets (buildHeader(), etc., are prohibited).
- **State Management Rules**: Separation of business logic from UI is STRICTLY ENFORCED. UI components MUST solely render state and dispatch events.

### II. Architecture
- **Required Pattern**: The project MUST utilize a Modular Feature-Driven Architecture combined with the Riverpod pattern.
- **Layer Boundaries**:
  - *Presentation*: UI (Widgets) and State Management (Riverpod Providers/Notifiers). Cannot access Data sources directly.
  - *Domain*: Entities, Repositories (Interfaces), and Use Cases. MUST NOT depend on any external strictly purely UI flutter libraries, though Riverpod annotations for DI and state are permitted.
  - *Data*: Models, Repositories (Implementations), and Data Sources (Remote/Local).
- **Dependency Rules**: Dependencies point INWARD. Domain is independent. Presentation and Data depend on Domain.

### III. State Management
- **Approved Solutions**:
flutter_riverpod is the ONLY approved state management and dependency injection solution for complex business logic.
- **Usage Rules**:
  - Notifiers/Providers MUST emit new state instances (immutability). Use equatable or freezed for state classes.
  - Ephemeral/Local UI state (e.g., text field focus, simple animations) MAY use StatefulWidget.
- **Prohibited Anti-patterns**: Global mutable state (outside providers), calling APIs directly from UI, and putting logic inside build methods are STRICTLY PROHIBITED.

### IV. UI/UX Standards
- **Reusable Components**: Common UI elements (buttons, text fields, dialogs) MUST be built as reusable components in a shared lib/core/ui package.
- **Theming Rules**: All styling MUST use the central ThemeData. Hardcoded colors, padding, and text styles in widgets are PROHIBITED.
- **Responsiveness**: UIs MUST be responsive and adapt to different screen sizes and orientations gracefully.

### V. Testing Requirements
- **Coverage**: Minimum test coverage of 80% is REQUIRED for Domain and Data layers.
- **Test Types**:
  - *Unit Tests*: Mandatory for all Notifiers, UseCases, Repositories, and Utility functions.
  - *Widget Tests*: Mandatory for all core reusable UI components.
  - *Integration Tests*: Required for critical user journeys.
- **Testability**: Code MUST use Dependency Injection (via Riverpod Provider overrides) to allow mocking of dependencies.

### VI. Performance & Optimization
- **Rebuilds**: Avoid unnecessary rebuilds. Use const constructors wherever possible. Use ref.watch selectively to limit state rebuilds.
- **Asset Management**: Images and heavy assets MUST be compressed and appropriately sized. Avoid synchronous heavy computations on the main thread.

### VII. Documentation
- **Feature Docs**: Every major feature MUST include a README.md explaining its purpose, architecture, and state.
- **Code Comments**: Public APIs MUST have /// DartDoc comments explaining *why* and *what*, not *how*.
- **Repository README**: The root README.md MUST contain setup instructions, script definitions, and architectural overviews.

## Non-Negotiables
These absolute rules CANNOT be broken under any circumstances.
1. **NO Direct Data Access from UI**: UI widgets calling APIs or databases directly will result in immediate PR rejection.
2. **NO Hardcoded Strings inside UI**: All user-facing strings MUST be localized using flutter_localizations / intl or centralized constant files.
3. **NO Committing Broken Tests**: Pushing code that breaks the test suite is prohibited. CI pipelines MUST pass.
4. **NO Force Pushing to main/master**: Branch protection rules MUST be respected. All merges require at least ONE approval.

*Consequences*: Repeated violations will require mandatory pair programming on future PRs and remedial architecture reviews.

## Governance
- **Amendments**: Changes to this constitution require a PR, team discussion, and majority approval from lead maintainers.
- **Versioning**: Using Semantic Versioning (MAJOR.MINOR.PATCH) for this document. MAJOR format changes, MINOR principle additions, PATCH wording.
- **Compliance**: All Pull Requests MUST be reviewed against these rules.

**Version**: 2.0.0 | **Ratified**: 2026-03-29 | **Last Amended**: 2026-03-29
