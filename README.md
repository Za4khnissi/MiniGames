# Modular Minigames

A modular Flutter app housing a collection of offline Pass & Play mini-games, built with Flutter and Riverpod.

## About the Project

This project serves as a dynamic platform for hosting various mini-games, with a focus on modularity and ease of integration. Each game is developed as a self-contained Flutter module, allowing for independent development and seamless addition to the main application.

### Key Features

- **Modular Architecture**: Each mini-game is a separate module, making it easy to add, remove, or update games without affecting the core application.
- **Dynamic Game Registry**: A central registry system dynamically discovers and loads available games, making them accessible from the main hub.
- **Offline First**: All games are designed to be played offline, making them perfect for "Pass & Play" scenarios.
- **Riverpod for State Management**: The app uses Riverpod for efficient and scalable state management.
- **GoRouter for Navigation**: Navigation is handled by GoRouter, providing a robust and declarative routing solution.

### Included Games

- **Mr. White**: A social deduction game where players must identify the imposter who doesn't know the secret word.

## Getting Started

This project is a starting point for a Flutter application. Follow the steps below to get the project up and running on your local machine.

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK**: For running the application.
- **Android SDK**: For building and running the app on Android.
- **Visual Studio Code or Android Studio**: For code editing and development.

For detailed instructions on how to install these dependencies, please refer to the [REQUIREMENTS.md](REQUIREMENTS.md) file.

### Installation

1. **Clone the repository:**
   ```sh
   git clone https://github.com/your-username/modular_minigames.git
   cd modular_minigames
   ```
2. **Install dependencies:**
   ```sh
   flutter pub get
   ```
3. **Run the app:**
   ```sh
   flutter run
   ```
## How to run the setup script
1. **Open a new PowerShell terminal as an administrator**
2. **Navigate to the project's root directory**
3. **Run the following command to allow the execution of the script**
   ```sh
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process
   ```
4. **Run the script**
   ```sh
   .\setup.ps1
   ```
