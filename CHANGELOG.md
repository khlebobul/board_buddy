# Changelog

## [1.4.6]

### Improvements
- Localized all four Sea Salt & Paper collection names across all ten supported languages.
- Fixed the Chinese and Japanese game titles in the game and rules lists, on the setup screen and in the rules.

### Technical updates
- Bumped the app version to 1.4.6 (build 44) for Android and iOS.

## [1.4.5]

### Technical updates
- Updated the libraries used to save games (`sqflite` 2.4.8) and request app reviews (`rate_my_app` 3.0.0).
- Updated Talker packages to 5.4.3 and `not_static_icons` to 0.58.0.
- Updated the screenshot editor’s Radix UI packages, Lucide, TypeScript, Playwright and `html-to-image`.
- Bumped the app version to 1.4.5 (build 43), including iOS project settings.

## [1.4.4]

### Improvements
- Restored the missing number attribute in the SET example across all languages and translated two DOS headings into Spanish.
- Kept game messages and the interface in sync when switching languages. Unsupported saved languages now fall back to English in settings too.

### Technical updates
- Migrated all ten languages to Flutter’s `gen-l10n` and added tests for plurals, placeholders and language fallback.
- Updated the app to use the standalone Material and Cupertino libraries.
- Updated Gradle to 9.5.0, Android Gradle Plugin to 9.3.1 and Kotlin to 2.4.20.
- Bumped the app version to 1.4.4 (build 42), including iOS project settings.

## [1.4.3]

### Improvements
- Feedback emails now include the application name, iOS/Android version, device model, app version and build, matching minimo_video.
- Copy the support address if the mail app cannot be opened.

### Technical updates
- Bumped the app version to 1.4.3 (build 41), including iOS project settings.

## [1.4.2]

### Technical updates
- Updated `upgrader` to 14.0.0 and wired its dialog to the standalone Material and Cupertino libraries so the update prompt keeps the app theme and localizations.
- Bumped the app version to 1.4.2 (build 40), including iOS project settings.

## [1.4.1]

### Technical updates
- Updated Flutter dependencies to the latest compatible versions, including localization and build tooling.
- Updated screenshot editor dependencies and refreshed dependency lockfiles.
- Bumped the app version to 1.4.1 (build 39), including iOS project settings.

## [1.4.0]

### New Features
- Added UNO Zero (UNO Golf) with round scoring for 2–8 players, lowest-total wins, ties, undo/redo, saved games, and rules in every supported language.

## [1.3.10]

### Technical updates
- Updated Flutter packages to the latest versions resolvable with the current SDK.

## [1.3.9]

- Updated links

## [1.3.8]

### Improvements
- Replaced the Common Counter multiplayer custom score keyboard with native phone keyboard input.
- Centered Common Counter score input text and cursor.
- Increased BottomGameBar arrow hit areas for easier undo/redo taps.

### Fixes
- Corrected Sea Salt & Paper collection scoring for shells, octopuses, penguins, and sailors.

## [1.3.7]

### Improvements
- Disabled Material tap ripple, highlight, hover, focus, and overlay effects across the app theme.
- Added spring-based press animations to shared buttons and main menu actions.
- Simplified games and rules menu rendering while keeping navigation behavior unchanged.
- Email subjects now use spaces without plus signs or dash separators.
- Removed favorite game request and contributors blocks from app screens.

### Technical updates
- Updated Flutter package constraints to the latest resolvable versions.
- Updated Android Gradle wrapper to 8.14 and Kotlin Gradle plugin to 2.2.20.
- Removed CocoaPods integration from the iOS project and switched plugin integration to Swift Package Manager.
- Raised the iOS deployment target to 15.0.
- Excluded generated localization files from analyzer lint checks.

## [1.3.6]

### Improvements
- Add support multi-digit score input

## [1.3.5]

### Technical updates
- Updated packages versions

## [1.3.4]

### New Features
- Added Hindi language support

## [1.3.3]

### New Features
- Added Korean language support

## [1.3.2]

### New Features
- Added Japanese language support

## [1.3.1]

### New Features
- Added Chinese language support

### Fixes
- Centralized game name identifiers across the application for improved consistency.

## [1.3.0]

### New Features
- Added Sea Salt & Paper board game with complete gameplay, including player management, score tracking, undo/redo functionality, and saved game support.
- Added game rules screen and interactive start screen for Sea Salt & Paper.
- Added specialized scoring dialogs for collections, color majority, and Mermaid victory conditions.

### Fixes
- Fixed snackbar styling for improved readability.
- Corrected minor formatting issues in existing games.

## [1.2.1]

### New Features
- Added Italian language support across the app
- Catan: Longest Road and Largest Army badges are now awardable and displayed on player cards

### Improvements
- Scrabble: Word modifiers can now be toggled on and off
- Munchkin: Redesigned game controls for improved usability
- Enhanced keyboard button animations across multiple games

## [1.2.0]

### New Features
- Added full **Catan** support: start screen, rules, playable game, map generator (#65), and scoring (#61)
- Added `upgrader` package for app updates (#67)

### UI Improvements
- Improved UI interactions and visual consistency
- All application icons have been replaced with animated ones using [not_static_icons](https://pub.dev/packages/not_static_icons) package (#66)

### Bug Fixes
- Minor application errors have been fixed

### Chores
- Updated versions of packages that are used in the application

## [1.1.0]

### New Features
- Added Thousand card game with complete gameplay including dealer selection, bidding, scoring phases, and interactive rules screens
- Improved tap reliability and hit detection across all game interfaces and interactive elements

### Bug Fixes
- Fixed `_showGameEndModal` game saving bug (#63)

## [1.0.12]

- Technical updates

## [1.0.11]

### Chores
- Introduced build automation to produce releases for multiple Android markets
- Removed header and winner text from game-end modals

## [1.0.10]

### New Features
- Added the ability to add new players directly from the game.

## [1.0.9]

### New Features
- Added support for negative values in counters and scores in Common Counter.
- Spanish is now available as a selectable language in the settings screen.
- Added a "Continue Game" option to the end-of-game modal for Uno, Uno Flip, and Dos games, allowing players to resume a finished game.

## [1.0.8]

### New Features
- Added haptic feedback (soft vibration) to various game and score adjustment interactions for a more tactile user experience.

### Bug Fixes
- Fixed Common Counter game's route bug

### UI Improvements
- Improved tap area responsiveness on several buttons and score controls.

## [1.0.7]

### New Features
- Added RuStore links for other apps on the About screen.

## [1.0.6]

### New Features
- French is now available as a selectable language in the settings screen.

## [1.0.5]

### New Features
- German is now available as a selectable language in the settings screen.

## [1.0.4]

### New Features
- Added support for temporary modifiers in the Munchkin game, allowing players to add or clear one-time modifiers to their score.
- Introduced a custom keyboard UI for managing temporary modifiers directly within the game screen.
- Temporary modifiers are now displayed in the player score widgets and included in the total strength calculation.

### UI Improvements
- Updated layout and spacing in the Munchkin game screen to better integrate the new custom keyboard and modifier display.

### Other Changes
- Email subject lines now include " - Board Buddy".
- Added new icons for modifiers and trash actions.

## [1.0.3]

### New Features
- Added timer tracking and persistence for both Common Counter and Set games, including saving/restoring timer state during app lifecycle events and navigation.

### Improvements
- Enhanced iOS app icons with dark mode variants.

## [1.0.2]

### New Features
- Introduced a "Keep Awake Mode" setting to prevent the device screen from turning off during use.
- Added a "Bingo" button and bonus scoring rule to Scrabble, with updated dialogs and input validation.

### Improvements
- Added extra spacing below trademark notices in game rules screens for better readability.

### Chores
- Added the wakelock_plus package as a new dependency.

## [1.0.1]

### New Features
- Introduced custom blurred dialogs and scroll views to enhance visual appeal and user experience.
- Added a new text style for consistent UI typography.
- Implemented in-app review prompts triggered after specific usage conditions.
- Added sharing functionality for users to recommend the app.
- Linked the my other app on the About screen.

### Improvements
- Updated dialogs and modals to include blurred backgrounds and fade-in animations.
- Enhanced scrollable areas in the Rules and About screens with blurred edge effects.
- Improved Snackbar behavior with floating style and longer visibility.
- Refined text and color styles for better readability and theme consistency.
- Improved bottom game bar layout to better handle device safe areas.
- Updated device language detection to use the latest platform API.
- Revamped About screen with updated styling, interactive elements, sharing, and rating options.

### Removed
- Removed the game results bottom sheet component.

## [1.0.0]

- Initial release of **board buddy**.
- Core functionality for tracking scores and key moments for
    - uno
    - uno flip
    - dos
    - scrabble
    - set
    - munchkin
    - universal counter
- Support for saving and loading game sessions.
