import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'l10n_de.dart';
import 'l10n_en.dart';
import 'l10n_es.dart';
import 'l10n_fr.dart';
import 'l10n_hi.dart';
import 'l10n_it.dart';
import 'l10n_ja.dart';
import 'l10n_ko.dart';
import 'l10n_ru.dart';
import 'l10n_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ru'),
    Locale('zh')
  ];

  /// No description provided for @boardBuddy.
  ///
  /// In en, this message translates to:
  /// **'board buddy'**
  String get boardBuddy;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'games'**
  String get games;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'rules'**
  String get rules;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'settings'**
  String get settings;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'back'**
  String get back;

  /// No description provided for @checkMyWebsite.
  ///
  /// In en, this message translates to:
  /// **'check my website'**
  String get checkMyWebsite;

  /// No description provided for @followMeOnXTwitter.
  ///
  /// In en, this message translates to:
  /// **'follow me on x (twitter)'**
  String get followMeOnXTwitter;

  /// No description provided for @githubRepository.
  ///
  /// In en, this message translates to:
  /// **'github repository'**
  String get githubRepository;

  /// No description provided for @sinceThisIsAnOpenSourceProjectYouCanLeave.
  ///
  /// In en, this message translates to:
  /// **'since this is an open-source project, feel free to contribute to it'**
  String get sinceThisIsAnOpenSourceProjectYouCanLeave;

  /// No description provided for @projectWebsite.
  ///
  /// In en, this message translates to:
  /// **'project website'**
  String get projectWebsite;

  /// No description provided for @rateTheApp.
  ///
  /// In en, this message translates to:
  /// **'rate the app'**
  String get rateTheApp;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'share with friends'**
  String get shareWithFriends;

  /// No description provided for @letsYouTrackScoresAndKeyMomentsEffortlesslyKeepingYour.
  ///
  /// In en, this message translates to:
  /// **' lets you track scores and key moments effortlessly, keeping your focus on the game'**
  String get letsYouTrackScoresAndKeyMomentsEffortlesslyKeepingYour;

  /// No description provided for @heyMyNameIsGleb.
  ///
  /// In en, this message translates to:
  /// **'hey! my name is gleb'**
  String get heyMyNameIsGleb;

  /// No description provided for @emailCopied.
  ///
  /// In en, this message translates to:
  /// **'email copied'**
  String get emailCopied;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'languages'**
  String get languages;

  /// No description provided for @reportABug.
  ///
  /// In en, this message translates to:
  /// **'report a bug'**
  String get reportABug;

  /// No description provided for @shareFeedback.
  ///
  /// In en, this message translates to:
  /// **'share feedback'**
  String get shareFeedback;

  /// No description provided for @featureRequest.
  ///
  /// In en, this message translates to:
  /// **'feature request'**
  String get featureRequest;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'others'**
  String get others;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'english'**
  String get english;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'russian'**
  String get russian;

  /// No description provided for @uno.
  ///
  /// In en, this message translates to:
  /// **'uno'**
  String get uno;

  /// No description provided for @scrabble.
  ///
  /// In en, this message translates to:
  /// **'scrabble'**
  String get scrabble;

  /// No description provided for @unoFlip.
  ///
  /// In en, this message translates to:
  /// **'uno flip'**
  String get unoFlip;

  /// No description provided for @dos.
  ///
  /// In en, this message translates to:
  /// **'dos'**
  String get dos;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'set'**
  String get set;

  /// No description provided for @munchkin.
  ///
  /// In en, this message translates to:
  /// **'munchkin'**
  String get munchkin;

  /// No description provided for @common.
  ///
  /// In en, this message translates to:
  /// **'counter'**
  String get common;

  /// No description provided for @gameGoal.
  ///
  /// In en, this message translates to:
  /// **'game goal:'**
  String get gameGoal;

  /// No description provided for @preparation.
  ///
  /// In en, this message translates to:
  /// **'preparation:'**
  String get preparation;

  /// No description provided for @munchkinGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'be the first to reach level 10 by fighting monsters, using equipment, curses, and abilities cards.'**
  String get munchkinGameObjectiveDescription;

  /// No description provided for @munchkinShuffleCardsInstruction.
  ///
  /// In en, this message translates to:
  /// **'shuffle the door and treasure cards and divide them into two separate decks.'**
  String get munchkinShuffleCardsInstruction;

  /// No description provided for @munchkinInitialCardsInstruction.
  ///
  /// In en, this message translates to:
  /// **'each player takes: 4 cards from the door deck and 4 cards from the treasure deck.'**
  String get munchkinInitialCardsInstruction;

  /// No description provided for @munchkinStartingGearInstruction.
  ///
  /// In en, this message translates to:
  /// **'players place their starting equipment cards on the table, if they have any.'**
  String get munchkinStartingGearInstruction;

  /// No description provided for @gameTurnTitle.
  ///
  /// In en, this message translates to:
  /// **'game turn:'**
  String get gameTurnTitle;

  /// No description provided for @munchkinTurnDescription.
  ///
  /// In en, this message translates to:
  /// **'the player draws the top card from the door deck. possible outcomes:'**
  String get munchkinTurnDescription;

  /// No description provided for @munchkinMonsterEncounter.
  ///
  /// In en, this message translates to:
  /// **'monster: fight it (see \'combat\').'**
  String get munchkinMonsterEncounter;

  /// No description provided for @munchkinCurseEncounter.
  ///
  /// In en, this message translates to:
  /// **'curse: immediately apply it to yourself.'**
  String get munchkinCurseEncounter;

  /// No description provided for @munchkinOtherCardEncounter.
  ///
  /// In en, this message translates to:
  /// **'any other card: keep it in your hand.'**
  String get munchkinOtherCardEncounter;

  /// No description provided for @munchkinNoMonsterActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'if there\'s no monster, the player can:'**
  String get munchkinNoMonsterActionsTitle;

  /// No description provided for @munchkinNoMonsterActionsDescription.
  ///
  /// In en, this message translates to:
  /// **'play a monster from their hand to fight (optional) or go \'looking for trouble\' (draw a card from the door deck into their hand).'**
  String get munchkinNoMonsterActionsDescription;

  /// No description provided for @munchkinCombatTitle.
  ///
  /// In en, this message translates to:
  /// **'combat (if there\'s a monster):'**
  String get munchkinCombatTitle;

  /// No description provided for @munchkinCombatCompareLevels.
  ///
  /// In en, this message translates to:
  /// **'compare your character\'s level (including bonuses) with the monster\'s level.'**
  String get munchkinCombatCompareLevels;

  /// No description provided for @munchkinCombatWinCondition.
  ///
  /// In en, this message translates to:
  /// **'if your level is equal to or higher, you win and gain treasures and a level.'**
  String get munchkinCombatWinCondition;

  /// No description provided for @munchkinCombatHelpOrBoost.
  ///
  /// In en, this message translates to:
  /// **'if your level is lower, you can: ask another player for help (negotiated) or use cards from your hand to boost yourself.'**
  String get munchkinCombatHelpOrBoost;

  /// No description provided for @munchkinCombatEscapeRules.
  ///
  /// In en, this message translates to:
  /// **'if you fail to win, escape (roll a die). a roll of 5 or 6 succeeds. if you fail to escape, follow the consequences listed on the monster card.'**
  String get munchkinCombatEscapeRules;

  /// No description provided for @munchkinEndTurnDiscardRules.
  ///
  /// In en, this message translates to:
  /// **'at the end of your turn, discard excess cards if you have more than 5. give them to the player with the lowest level.'**
  String get munchkinEndTurnDiscardRules;

  /// No description provided for @cardTypesTitle.
  ///
  /// In en, this message translates to:
  /// **'types of cards:'**
  String get cardTypesTitle;

  /// No description provided for @munchkinMonstersCardType.
  ///
  /// In en, this message translates to:
  /// **'monsters — fight them to level up.'**
  String get munchkinMonstersCardType;

  /// No description provided for @munchkinEquipmentCardType.
  ///
  /// In en, this message translates to:
  /// **'equipment — provides bonuses to your level during combat.'**
  String get munchkinEquipmentCardType;

  /// No description provided for @munchkinCursesCardType.
  ///
  /// In en, this message translates to:
  /// **'curses — hinder your character or other players.'**
  String get munchkinCursesCardType;

  /// No description provided for @munchkinMonsterEnhancersCardType.
  ///
  /// In en, this message translates to:
  /// **'monster enhancers — increase the monster\'s strength.'**
  String get munchkinMonsterEnhancersCardType;

  /// No description provided for @munchkinOneTimeItemsCardType.
  ///
  /// In en, this message translates to:
  /// **'one-time-use items — used in combat or for other effects.'**
  String get munchkinOneTimeItemsCardType;

  /// No description provided for @specialRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'special rules:'**
  String get specialRulesTitle;

  /// No description provided for @munchkinMonsterVictoryReward.
  ///
  /// In en, this message translates to:
  /// **'monster victory: defeating a monster grants you a level and treasures.'**
  String get munchkinMonsterVictoryReward;

  /// No description provided for @munchkinLevel10Condition.
  ///
  /// In en, this message translates to:
  /// **'level 10: the final level can only be achieved by defeating a monster.'**
  String get munchkinLevel10Condition;

  /// No description provided for @munchkinDeathRules.
  ///
  /// In en, this message translates to:
  /// **'death: you lose all cards except your level and races (or classes).'**
  String get munchkinDeathRules;

  /// No description provided for @victoryTitle.
  ///
  /// In en, this message translates to:
  /// **'victory:'**
  String get victoryTitle;

  /// No description provided for @munchkinVictoryCondition.
  ///
  /// In en, this message translates to:
  /// **'the first player to reach level 10 wins!'**
  String get munchkinVictoryCondition;

  /// No description provided for @munchkinTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'munchkin® is a registered trademark of steve jackson games.'**
  String get munchkinTrademarkNotice;

  /// No description provided for @setGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'find a set (a group of 3 cards) where each attribute is either the same across all cards or different on all cards.'**
  String get setGameObjectiveDescription;

  /// No description provided for @setCardAttributesTitle.
  ///
  /// In en, this message translates to:
  /// **'card attributes:'**
  String get setCardAttributesTitle;

  /// No description provided for @setCardAttributesDescription.
  ///
  /// In en, this message translates to:
  /// **'each card is unique and has 4 attributes:'**
  String get setCardAttributesDescription;

  /// No description provided for @setCardAttributeNumberOfSymbols.
  ///
  /// In en, this message translates to:
  /// **'number of symbols: 1, 2, or 3.'**
  String get setCardAttributeNumberOfSymbols;

  /// No description provided for @setCardAttributeSymbolType.
  ///
  /// In en, this message translates to:
  /// **'symbol type: oval, diamond, wave.'**
  String get setCardAttributeSymbolType;

  /// No description provided for @setCardAttributeSymbolColor.
  ///
  /// In en, this message translates to:
  /// **'symbol color: red, green, purple.'**
  String get setCardAttributeSymbolColor;

  /// No description provided for @setCardAttributeFillType.
  ///
  /// In en, this message translates to:
  /// **'fill type: empty, striped, solid.'**
  String get setCardAttributeFillType;

  /// No description provided for @setGameTurnStepDealerSetup.
  ///
  /// In en, this message translates to:
  /// **'the dealer places 12 cards.'**
  String get setGameTurnStepDealerSetup;

  /// No description provided for @setGameTurnStepFindingSet.
  ///
  /// In en, this message translates to:
  /// **'players simultaneously search for a set. the first to find one calls out: \'set!\''**
  String get setGameTurnStepFindingSet;

  /// No description provided for @setGameTurnStepValidation.
  ///
  /// In en, this message translates to:
  /// **'validate correctness: if correct, the player takes the cards, and the dealer replaces them with 3 new ones. if incorrect, the player loses 1 point or skips a turn (as agreed).'**
  String get setGameTurnStepValidation;

  /// No description provided for @setGameTurnStepContinue.
  ///
  /// In en, this message translates to:
  /// **'example of a correct set:'**
  String get setGameTurnStepContinue;

  /// No description provided for @setExampleOfValidSetColor.
  ///
  /// In en, this message translates to:
  /// **'attribute \'color\': different (red, green, purple).'**
  String get setExampleOfValidSetColor;

  /// No description provided for @setExampleOfValidSetNumber.
  ///
  /// In en, this message translates to:
  /// **'attribute \'number\': same (two).'**
  String get setExampleOfValidSetNumber;

  /// No description provided for @setExampleOfValidSetType.
  ///
  /// In en, this message translates to:
  /// **'attribute \'type\': different (oval, diamond, wave).'**
  String get setExampleOfValidSetType;

  /// No description provided for @setExampleOfValidSetFill.
  ///
  /// In en, this message translates to:
  /// **'attribute \'fill\': same (striped).'**
  String get setExampleOfValidSetFill;

  /// No description provided for @setNoSetFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'what to do if no set is found:'**
  String get setNoSetFoundTitle;

  /// No description provided for @setNoSetFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'if no set exists among the 12 cards, the dealer adds 3 cards (up to a maximum of 21 cards). among 21 cards, a set always exists.'**
  String get setNoSetFoundDescription;

  /// No description provided for @setScoringTitle.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get setScoringTitle;

  /// No description provided for @setScoringPointPerSet.
  ///
  /// In en, this message translates to:
  /// **'1 point per found set.'**
  String get setScoringPointPerSet;

  /// No description provided for @setScoringGameEnd.
  ///
  /// In en, this message translates to:
  /// **'the game ends when the deck runs out or a predefined point total is reached.'**
  String get setScoringGameEnd;

  /// No description provided for @setImportantRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'important rules:'**
  String get setImportantRulesTitle;

  /// No description provided for @setImportantRuleConfirmation.
  ///
  /// In en, this message translates to:
  /// **'a new set cannot be declared until the previous one is confirmed.'**
  String get setImportantRuleConfirmation;

  /// No description provided for @setImportantRuleCardPosition.
  ///
  /// In en, this message translates to:
  /// **'cards forming a set can be arranged in any order.'**
  String get setImportantRuleCardPosition;

  /// No description provided for @setImportantRuleSimplifiedMode.
  ///
  /// In en, this message translates to:
  /// **'for learning, the game can be simplified by using only 3 attributes.'**
  String get setImportantRuleSimplifiedMode;

  /// No description provided for @setTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'set® is a registered trademark of set enterprises, inc.'**
  String get setTrademarkNotice;

  /// No description provided for @scrabbleGameSetTitle.
  ///
  /// In en, this message translates to:
  /// **'game set:'**
  String get scrabbleGameSetTitle;

  /// No description provided for @scrabbleGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'form words on the board crossword-style. score more points than your opponents.'**
  String get scrabbleGameObjectiveDescription;

  /// No description provided for @scrabbleGameSetBoard.
  ///
  /// In en, this message translates to:
  /// **'15x15 board.'**
  String get scrabbleGameSetBoard;

  /// No description provided for @scrabbleGameSetLetters.
  ///
  /// In en, this message translates to:
  /// **'104 tiles (including 2 blanks).'**
  String get scrabbleGameSetLetters;

  /// No description provided for @scrabbleGameSetAccessories.
  ///
  /// In en, this message translates to:
  /// **'4 racks, tile bag.'**
  String get scrabbleGameSetAccessories;

  /// No description provided for @scrabblePreparationShuffle.
  ///
  /// In en, this message translates to:
  /// **'shuffle the tiles in the bag.'**
  String get scrabblePreparationShuffle;

  /// No description provided for @scrabblePreparationDrawTiles.
  ///
  /// In en, this message translates to:
  /// **'each player draws 7 tiles.'**
  String get scrabblePreparationDrawTiles;

  /// No description provided for @scrabblePreparationFirstTurnRule.
  ///
  /// In en, this message translates to:
  /// **'the first turn goes to the player whose randomly drawn tile is closest to the start of the alphabet.'**
  String get scrabblePreparationFirstTurnRule;

  /// No description provided for @scrabbleTurnRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'turn rules:'**
  String get scrabbleTurnRulesTitle;

  /// No description provided for @scrabbleTurnRuleFirstWord.
  ///
  /// In en, this message translates to:
  /// **'first word: must pass through the center square (star).'**
  String get scrabbleTurnRuleFirstWord;

  /// No description provided for @scrabbleTurnRuleWordDirection.
  ///
  /// In en, this message translates to:
  /// **'all words must be placed horizontally or vertically.'**
  String get scrabbleTurnRuleWordDirection;

  /// No description provided for @scrabbleTurnRuleLetterPlacement.
  ///
  /// In en, this message translates to:
  /// **'each new tile must form part of a new or existing word.'**
  String get scrabbleTurnRuleLetterPlacement;

  /// No description provided for @scrabbleScoringTitle.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get scrabbleScoringTitle;

  /// No description provided for @scrabbleScoringWordPoints.
  ///
  /// In en, this message translates to:
  /// **'points for a word: sum of tile points + bonuses from board spaces.'**
  String get scrabbleScoringWordPoints;

  /// No description provided for @scrabbleScoringBlueBonus.
  ///
  /// In en, this message translates to:
  /// **'blue spaces double/triple the letter score.'**
  String get scrabbleScoringBlueBonus;

  /// No description provided for @scrabbleScoringRedBonus.
  ///
  /// In en, this message translates to:
  /// **'red spaces double/triple the word score.'**
  String get scrabbleScoringRedBonus;

  /// No description provided for @scrabbleFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'features:'**
  String get scrabbleFeaturesTitle;

  /// No description provided for @scrabbleFeatureBlankTile.
  ///
  /// In en, this message translates to:
  /// **'blank tiles can represent any letter but score no points.'**
  String get scrabbleFeatureBlankTile;

  /// No description provided for @scrabbleFeatureSevenTileBonus.
  ///
  /// In en, this message translates to:
  /// **'using all 7 tiles in a turn earns a 50-point bonus.'**
  String get scrabbleFeatureSevenTileBonus;

  /// No description provided for @scrabbleFeatureRefillTiles.
  ///
  /// In en, this message translates to:
  /// **'players draw tiles after each turn to refill their racks to 7.'**
  String get scrabbleFeatureRefillTiles;

  /// No description provided for @endGameTitle.
  ///
  /// In en, this message translates to:
  /// **'end of game:'**
  String get endGameTitle;

  /// No description provided for @scrabbleEndGameNoTiles.
  ///
  /// In en, this message translates to:
  /// **'the game ends when there are no tiles left and no moves can be made.'**
  String get scrabbleEndGameNoTiles;

  /// No description provided for @scrabbleEndGameSkippedTurns.
  ///
  /// In en, this message translates to:
  /// **'the game ends if all players pass their turns twice.'**
  String get scrabbleEndGameSkippedTurns;

  /// No description provided for @scrabbleEndGameRemainingTilesPenalty.
  ///
  /// In en, this message translates to:
  /// **'unplayed tiles are subtracted from the player\'s score.'**
  String get scrabbleEndGameRemainingTilesPenalty;

  /// No description provided for @scrabbleAdditionalPointsTitle.
  ///
  /// In en, this message translates to:
  /// **'additional rules:'**
  String get scrabbleAdditionalPointsTitle;

  /// No description provided for @scrabbleAdditionalReplaceTiles.
  ///
  /// In en, this message translates to:
  /// **'players may swap tiles and pass their turn.'**
  String get scrabbleAdditionalReplaceTiles;

  /// No description provided for @scrabbleAdditionalDisputedWords.
  ///
  /// In en, this message translates to:
  /// **'challenged words are checked in an agreed-upon dictionary.'**
  String get scrabbleAdditionalDisputedWords;

  /// No description provided for @scrabbleAdditionalWordRules.
  ///
  /// In en, this message translates to:
  /// **'all words must be complete and adhere to language rules.'**
  String get scrabbleAdditionalWordRules;

  /// No description provided for @scrabbleTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'scrabble® is a registered trademark of hasbro, inc.'**
  String get scrabbleTrademarkNotice;

  /// No description provided for @unoGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'be the first to play all your cards and score points from your opponents\' remaining cards. the first player to reach 500 points wins.'**
  String get unoGameObjectiveDescription;

  /// No description provided for @unoPreparationDistributeCards.
  ///
  /// In en, this message translates to:
  /// **'deal 7 cards to each player.'**
  String get unoPreparationDistributeCards;

  /// No description provided for @unoPreparationDeckInCenter.
  ///
  /// In en, this message translates to:
  /// **'place the remaining deck in the center as the draw pile.'**
  String get unoPreparationDeckInCenter;

  /// No description provided for @unoPreparationFlipFirstCard.
  ///
  /// In en, this message translates to:
  /// **'flip the top card to start the discard pile.'**
  String get unoPreparationFlipFirstCard;

  /// No description provided for @unoGameTurnTitle.
  ///
  /// In en, this message translates to:
  /// **'players take turns playing a card that matches the top card by color, number, or symbol.'**
  String get unoGameTurnTitle;

  /// No description provided for @unoTurnRuleMatchCard.
  ///
  /// In en, this message translates to:
  /// **'players take turns playing a card that matches the top card by color, number, or symbol.'**
  String get unoTurnRuleMatchCard;

  /// No description provided for @unoTurnRuleDrawCard.
  ///
  /// In en, this message translates to:
  /// **'if you can\'t play, draw a card. if it\'s playable, you can play it immediately.'**
  String get unoTurnRuleDrawCard;

  /// No description provided for @unoTurnRuleOptionalDraw.
  ///
  /// In en, this message translates to:
  /// **'players may draw a card even if they have a playable one, but they can\'t play it on the same turn.'**
  String get unoTurnRuleOptionalDraw;

  /// No description provided for @unoActiveCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'action cards:'**
  String get unoActiveCardsTitle;

  /// No description provided for @unoActiveCardSkipTurn.
  ///
  /// In en, this message translates to:
  /// **'\'skip\': the next player loses their turn.'**
  String get unoActiveCardSkipTurn;

  /// No description provided for @unoActiveCardDrawTwo.
  ///
  /// In en, this message translates to:
  /// **'\'draw two\': the next player draws 2 cards and loses their turn.'**
  String get unoActiveCardDrawTwo;

  /// No description provided for @unoActiveCardReverse.
  ///
  /// In en, this message translates to:
  /// **'\'reverse\': reverses the direction of play.'**
  String get unoActiveCardReverse;

  /// No description provided for @unoActiveCardWild.
  ///
  /// In en, this message translates to:
  /// **'\'wild\': allows you to choose the color of play.'**
  String get unoActiveCardWild;

  /// No description provided for @unoActiveCardWildDrawFour.
  ///
  /// In en, this message translates to:
  /// **'\'wild draw four\': choose the color, and the next player draws 4 cards. you can only play it if you have no matching cards.'**
  String get unoActiveCardWildDrawFour;

  /// No description provided for @specialCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'special cards:'**
  String get specialCardsTitle;

  /// No description provided for @unoSpecialCardSwap.
  ///
  /// In en, this message translates to:
  /// **'\'swap hands\': swap hands with any player and choose the color.'**
  String get unoSpecialCardSwap;

  /// No description provided for @unoSpecialCardBlank.
  ///
  /// In en, this message translates to:
  /// **'\'blank card\': make a rule before starting the game.'**
  String get unoSpecialCardBlank;

  /// No description provided for @unoSpecialRuleUnoCall.
  ///
  /// In en, this message translates to:
  /// **'forget to say \'uno\'? draw 2 cards if caught before the next player\'s turn.'**
  String get unoSpecialRuleUnoCall;

  /// No description provided for @unoSpecialRuleReshuffle.
  ///
  /// In en, this message translates to:
  /// **'if the draw pile is empty, reshuffle the discard pile.'**
  String get unoSpecialRuleReshuffle;

  /// No description provided for @unoScoringTitle.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get unoScoringTitle;

  /// No description provided for @unoScoringNumberCards.
  ///
  /// In en, this message translates to:
  /// **'number cards: face value.'**
  String get unoScoringNumberCards;

  /// No description provided for @unoScoring20PointsCards.
  ///
  /// In en, this message translates to:
  /// **'\'skip\', \'draw two\', \'reverse\': 20 points.'**
  String get unoScoring20PointsCards;

  /// No description provided for @unoScoring50PointsCards.
  ///
  /// In en, this message translates to:
  /// **'\'wild\', \'wild draw four\': 50 points.'**
  String get unoScoring50PointsCards;

  /// No description provided for @unoScoring40PointsCards.
  ///
  /// In en, this message translates to:
  /// **'\'swap hands\', \'blank card\': 40 points.'**
  String get unoScoring40PointsCards;

  /// No description provided for @unoVictory500Points.
  ///
  /// In en, this message translates to:
  /// **'the first player to reach 500 points wins.'**
  String get unoVictory500Points;

  /// No description provided for @unoVictoryLowestScoreAlternative.
  ///
  /// In en, this message translates to:
  /// **'alternative: the player with the lowest score wins after the game ends.'**
  String get unoVictoryLowestScoreAlternative;

  /// No description provided for @unoTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'uno® is a registered trademark of mattel.'**
  String get unoTrademarkNotice;

  /// No description provided for @unoFlipGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'play all your cards and score points from your opponents\' remaining cards. the first player to reach 500 points wins.'**
  String get unoFlipGameObjectiveDescription;

  /// No description provided for @unoFlipGameStartTitle.
  ///
  /// In en, this message translates to:
  /// **'game start:'**
  String get unoFlipGameStartTitle;

  /// No description provided for @unoFlipGameStartDealCards.
  ///
  /// In en, this message translates to:
  /// **'each player receives 7 cards.'**
  String get unoFlipGameStartDealCards;

  /// No description provided for @unoFlipGameStartLightSide.
  ///
  /// In en, this message translates to:
  /// **'start the game on the light side of the deck.'**
  String get unoFlipGameStartLightSide;

  /// No description provided for @unoFlipTurnRuleMatchCard.
  ///
  /// In en, this message translates to:
  /// **'play a card matching the top card by color, number, or symbol.'**
  String get unoFlipTurnRuleMatchCard;

  /// No description provided for @unoFlipTurnRuleDrawCard.
  ///
  /// In en, this message translates to:
  /// **'if no matching card is available, draw from the pile.'**
  String get unoFlipTurnRuleDrawCard;

  /// No description provided for @unoFlipTurnRuleFlipCard.
  ///
  /// In en, this message translates to:
  /// **'\'flip\' card switches the game to the other side of the deck.'**
  String get unoFlipTurnRuleFlipCard;

  /// No description provided for @unoFlipLightSideCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'light side:'**
  String get unoFlipLightSideCardsTitle;

  /// No description provided for @unoFlipLightSideDrawOne.
  ///
  /// In en, this message translates to:
  /// **'\'draw one\''**
  String get unoFlipLightSideDrawOne;

  /// No description provided for @unoFlipLightSideReverse.
  ///
  /// In en, this message translates to:
  /// **'\'reverse\''**
  String get unoFlipLightSideReverse;

  /// No description provided for @unoFlipLightSideSkipTurn.
  ///
  /// In en, this message translates to:
  /// **'\'skip turn\''**
  String get unoFlipLightSideSkipTurn;

  /// No description provided for @unoFlipLightSideWildCard.
  ///
  /// In en, this message translates to:
  /// **'\'wild\''**
  String get unoFlipLightSideWildCard;

  /// No description provided for @unoFlipLightSideWildDrawTwo.
  ///
  /// In en, this message translates to:
  /// **'\'wild draw two\''**
  String get unoFlipLightSideWildDrawTwo;

  /// No description provided for @unoFlipDarkSideCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'dark side:'**
  String get unoFlipDarkSideCardsTitle;

  /// No description provided for @unoFlipDarkSideDrawFive.
  ///
  /// In en, this message translates to:
  /// **'\'draw five\''**
  String get unoFlipDarkSideDrawFive;

  /// No description provided for @unoFlipDarkSideReverse.
  ///
  /// In en, this message translates to:
  /// **'\'reverse\''**
  String get unoFlipDarkSideReverse;

  /// No description provided for @unoFlipDarkSideSkipAll.
  ///
  /// In en, this message translates to:
  /// **'\'skip all\''**
  String get unoFlipDarkSideSkipAll;

  /// No description provided for @unoFlipDarkSideWildCard.
  ///
  /// In en, this message translates to:
  /// **'\'wild\''**
  String get unoFlipDarkSideWildCard;

  /// No description provided for @unoFlipDarkSideDrawUntilColor.
  ///
  /// In en, this message translates to:
  /// **'\'draw until matching color\''**
  String get unoFlipDarkSideDrawUntilColor;

  /// No description provided for @unoFlipKeyMomentFlipCardEffect.
  ///
  /// In en, this message translates to:
  /// **'after a \'flip\' card, the entire game switches sides.'**
  String get unoFlipKeyMomentFlipCardEffect;

  /// No description provided for @unoFlipKeyMoment.
  ///
  /// In en, this message translates to:
  /// **'key moments:'**
  String get unoFlipKeyMoment;

  /// No description provided for @unoFlipKeyMomentUnoCall.
  ///
  /// In en, this message translates to:
  /// **'when playing your second-to-last card, call \'uno!\' if you forget and are caught, draw 2 cards.'**
  String get unoFlipKeyMomentUnoCall;

  /// No description provided for @unoFlipScoringTitle.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get unoFlipScoringTitle;

  /// No description provided for @unoFlipScoringRoundWinnerPoints.
  ///
  /// In en, this message translates to:
  /// **'round winner scores points for opponents\' remaining cards:'**
  String get unoFlipScoringRoundWinnerPoints;

  /// No description provided for @unoFlipScoringNumberCards.
  ///
  /// In en, this message translates to:
  /// **'number cards: face value.'**
  String get unoFlipScoringNumberCards;

  /// No description provided for @unoFlipScoringActiveCards.
  ///
  /// In en, this message translates to:
  /// **'action cards: 20–60 points depending on type.'**
  String get unoFlipScoringActiveCards;

  /// No description provided for @unoFlipVictory500Points.
  ///
  /// In en, this message translates to:
  /// **'the first player to reach 500 points wins.'**
  String get unoFlipVictory500Points;

  /// No description provided for @unoFlipVictoryLowestScoreAlternative.
  ///
  /// In en, this message translates to:
  /// **'alternative: the player with the lowest score wins after the game ends.'**
  String get unoFlipVictoryLowestScoreAlternative;

  /// No description provided for @unoFlipTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'uno flip® is a registered trademark of mattel.'**
  String get unoFlipTrademarkNotice;

  /// No description provided for @dosGameObjectiveTitle.
  ///
  /// In en, this message translates to:
  /// **'objective:'**
  String get dosGameObjectiveTitle;

  /// No description provided for @dosGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'play all your cards and score points from your opponents\' remaining cards. the first player to reach 200 points wins.'**
  String get dosGameObjectiveDescription;

  /// No description provided for @dosPreparationDealCards.
  ///
  /// In en, this message translates to:
  /// **'deal 7 cards to each player.'**
  String get dosPreparationDealCards;

  /// No description provided for @dosPreparationCentralRow.
  ///
  /// In en, this message translates to:
  /// **'place 2 cards in the \'center row\''**
  String get dosPreparationCentralRow;

  /// No description provided for @dosPreparationDrawPile.
  ///
  /// In en, this message translates to:
  /// **'put the rest of the deck next to it as the draw pile.'**
  String get dosPreparationDrawPile;

  /// No description provided for @dosTurnRulePickCards.
  ///
  /// In en, this message translates to:
  /// **'players take turns matching cards from their hand to cards in the center row:'**
  String get dosTurnRulePickCards;

  /// No description provided for @dosTurnRuleSingleMatch.
  ///
  /// In en, this message translates to:
  /// **'single match: a card matches by number.'**
  String get dosTurnRuleSingleMatch;

  /// No description provided for @dosTurnRuleDoubleMatch.
  ///
  /// In en, this message translates to:
  /// **'double match: two cards add up to the number on a center row card.'**
  String get dosTurnRuleDoubleMatch;

  /// No description provided for @dosTurnRuleDrawCard.
  ///
  /// In en, this message translates to:
  /// **'if no match is possible, draw a card. if it matches, you can play it.'**
  String get dosTurnRuleDrawCard;

  /// No description provided for @dosTurnRuleEndTurn.
  ///
  /// In en, this message translates to:
  /// **'at the end of your turn, refill the center row to 2 cards.'**
  String get dosTurnRuleEndTurn;

  /// No description provided for @dosBonusNumberColorMatchAddCard.
  ///
  /// In en, this message translates to:
  /// **'bonuses:'**
  String get dosBonusNumberColorMatchAddCard;

  /// No description provided for @dosBonus.
  ///
  /// In en, this message translates to:
  /// **'bonuses:'**
  String get dosBonus;

  /// No description provided for @dosBonusDoubleColorMatchDrawCard.
  ///
  /// In en, this message translates to:
  /// **'double color match: all other players draw 1 card.'**
  String get dosBonusDoubleColorMatchDrawCard;

  /// No description provided for @dosSpecialCardWildDos.
  ///
  /// In en, this message translates to:
  /// **'\'wild dos\': substitutes for two cards of any color.'**
  String get dosSpecialCardWildDos;

  /// No description provided for @dosSpecialCardWildNumber.
  ///
  /// In en, this message translates to:
  /// **'\'wild #\': substitutes for any number (1–10) of its color.'**
  String get dosSpecialCardWildNumber;

  /// No description provided for @dosSpecialRuleDosCall.
  ///
  /// In en, this message translates to:
  /// **'when you have 2 cards left, call \'dos!\' if you forget and are caught, draw 2 cards.'**
  String get dosSpecialRuleDosCall;

  /// No description provided for @dosSpecialRule.
  ///
  /// In en, this message translates to:
  /// **'special rule:'**
  String get dosSpecialRule;

  /// No description provided for @dosScoringNumberCards.
  ///
  /// In en, this message translates to:
  /// **'number cards: face value.'**
  String get dosScoringNumberCards;

  /// No description provided for @dosScoring.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get dosScoring;

  /// No description provided for @dosScoringWildDos.
  ///
  /// In en, this message translates to:
  /// **'\'wild dos\': 20 points.'**
  String get dosScoringWildDos;

  /// No description provided for @dosScoringWildNumber.
  ///
  /// In en, this message translates to:
  /// **'\'wild #\': 40 points.'**
  String get dosScoringWildNumber;

  /// No description provided for @dosVictory200Points.
  ///
  /// In en, this message translates to:
  /// **'the first player to reach 200 points wins.'**
  String get dosVictory200Points;

  /// No description provided for @dosTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'dos® is a registered trademark of mattel.'**
  String get dosTrademarkNotice;

  /// No description provided for @setGameTurnStepFour.
  ///
  /// In en, this message translates to:
  /// **'the game continues.'**
  String get setGameTurnStepFour;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'dark'**
  String get dark;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'results'**
  String get results;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'close'**
  String get close;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'players'**
  String get players;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get total;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'name'**
  String get name;

  /// No description provided for @round.
  ///
  /// In en, this message translates to:
  /// **'round'**
  String get round;

  /// No description provided for @gear.
  ///
  /// In en, this message translates to:
  /// **'gear'**
  String get gear;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'level'**
  String get level;

  /// No description provided for @totalStrength.
  ///
  /// In en, this message translates to:
  /// **'total strength: '**
  String get totalStrength;

  /// No description provided for @modifiers.
  ///
  /// In en, this message translates to:
  /// **'modifiers'**
  String get modifiers;

  /// No description provided for @addPlayer.
  ///
  /// In en, this message translates to:
  /// **'add player'**
  String get addPlayer;

  /// No description provided for @race1.
  ///
  /// In en, this message translates to:
  /// **'race 1'**
  String get race1;

  /// No description provided for @dwarf.
  ///
  /// In en, this message translates to:
  /// **'dwarf'**
  String get dwarf;

  /// No description provided for @elf.
  ///
  /// In en, this message translates to:
  /// **'elf'**
  String get elf;

  /// No description provided for @halfling.
  ///
  /// In en, this message translates to:
  /// **'halfling'**
  String get halfling;

  /// No description provided for @halfBreed.
  ///
  /// In en, this message translates to:
  /// **'half breed'**
  String get halfBreed;

  /// No description provided for @human.
  ///
  /// In en, this message translates to:
  /// **'human'**
  String get human;

  /// No description provided for @secondRace.
  ///
  /// In en, this message translates to:
  /// **'race 2'**
  String get secondRace;

  /// No description provided for @class1.
  ///
  /// In en, this message translates to:
  /// **'class 1'**
  String get class1;

  /// No description provided for @cleric.
  ///
  /// In en, this message translates to:
  /// **'cleric'**
  String get cleric;

  /// No description provided for @thief.
  ///
  /// In en, this message translates to:
  /// **'thief'**
  String get thief;

  /// No description provided for @warrior.
  ///
  /// In en, this message translates to:
  /// **'warrior'**
  String get warrior;

  /// No description provided for @wizard.
  ///
  /// In en, this message translates to:
  /// **'wizard'**
  String get wizard;

  /// No description provided for @superMunch.
  ///
  /// In en, this message translates to:
  /// **'super munch.'**
  String get superMunch;

  /// No description provided for @noClass.
  ///
  /// In en, this message translates to:
  /// **'no class'**
  String get noClass;

  /// No description provided for @class2.
  ///
  /// In en, this message translates to:
  /// **'class 2'**
  String get class2;

  /// No description provided for @leftHand.
  ///
  /// In en, this message translates to:
  /// **'left hand'**
  String get leftHand;

  /// No description provided for @noItem.
  ///
  /// In en, this message translates to:
  /// **'no item'**
  String get noItem;

  /// No description provided for @sword.
  ///
  /// In en, this message translates to:
  /// **'sword'**
  String get sword;

  /// No description provided for @bigSword.
  ///
  /// In en, this message translates to:
  /// **'big sword'**
  String get bigSword;

  /// No description provided for @twoHanded.
  ///
  /// In en, this message translates to:
  /// **'two handed'**
  String get twoHanded;

  /// No description provided for @rightHand.
  ///
  /// In en, this message translates to:
  /// **'right hand'**
  String get rightHand;

  /// No description provided for @firstBonus.
  ///
  /// In en, this message translates to:
  /// **'first bonus'**
  String get firstBonus;

  /// No description provided for @secondBonus.
  ///
  /// In en, this message translates to:
  /// **'second bonus'**
  String get secondBonus;

  /// No description provided for @headGear.
  ///
  /// In en, this message translates to:
  /// **'head gear'**
  String get headGear;

  /// No description provided for @armour.
  ///
  /// In en, this message translates to:
  /// **'armour'**
  String get armour;

  /// No description provided for @boots.
  ///
  /// In en, this message translates to:
  /// **'boots'**
  String get boots;

  /// No description provided for @magic.
  ///
  /// In en, this message translates to:
  /// **'magic'**
  String get magic;

  /// No description provided for @bigMagic.
  ///
  /// In en, this message translates to:
  /// **'big magic'**
  String get bigMagic;

  /// No description provided for @helmet.
  ///
  /// In en, this message translates to:
  /// **'helmet'**
  String get helmet;

  /// No description provided for @bigHelmet.
  ///
  /// In en, this message translates to:
  /// **'big helmet'**
  String get bigHelmet;

  /// No description provided for @bigArmour.
  ///
  /// In en, this message translates to:
  /// **'big armour'**
  String get bigArmour;

  /// No description provided for @bigBoots.
  ///
  /// In en, this message translates to:
  /// **'big boots'**
  String get bigBoots;

  /// No description provided for @enterAWord.
  ///
  /// In en, this message translates to:
  /// **'enter a word'**
  String get enterAWord;

  /// No description provided for @blankTile.
  ///
  /// In en, this message translates to:
  /// **'blank\ntile'**
  String get blankTile;

  /// No description provided for @nWord.
  ///
  /// In en, this message translates to:
  /// **'\nword'**
  String get nWord;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'finish'**
  String get finish;

  /// No description provided for @eachCardHasANumberDeterminingItsValue.
  ///
  /// In en, this message translates to:
  /// **'each card has a number, determining its value.'**
  String get eachCardHasANumberDeterminingItsValue;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get points;

  /// No description provided for @pointsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{point} other{points}}'**
  String pointsCount(int count);

  /// No description provided for @wildDrawTwoCardDosInfo.
  ///
  /// In en, this message translates to:
  /// **'wild draw two card'**
  String get wildDrawTwoCardDosInfo;

  /// No description provided for @canBeAnyColorChosenByTheCurrentPlayerIfDosInfo.
  ///
  /// In en, this message translates to:
  /// **'can be any color chosen by the current player. if drawn, the player decides the color.'**
  String get canBeAnyColorChosenByTheCurrentPlayerIfDosInfo;

  /// No description provided for @canRepresentAnyNumberForItsOwnParticularColorDosInfo.
  ///
  /// In en, this message translates to:
  /// **'can represent any number for its own particular color.'**
  String get canRepresentAnyNumberForItsOwnParticularColorDosInfo;

  /// No description provided for @wildCardOneDosInfo.
  ///
  /// In en, this message translates to:
  /// **'wild # card'**
  String get wildCardOneDosInfo;

  /// No description provided for @numberCards.
  ///
  /// In en, this message translates to:
  /// **'number cards'**
  String get numberCards;

  /// No description provided for @reverseCardUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'reverse card'**
  String get reverseCardUnoInfo;

  /// No description provided for @changesTheDirectionOfPlayUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'changes the direction of play.'**
  String get changesTheDirectionOfPlayUnoInfo;

  /// No description provided for @skipCardUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'skip card'**
  String get skipCardUnoInfo;

  /// No description provided for @drawTwoCardUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'draw two card'**
  String get drawTwoCardUnoInfo;

  /// No description provided for @wildCardUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'wild card'**
  String get wildCardUnoInfo;

  /// No description provided for @wildShuffleHandsCardUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'wild shuffle hands card'**
  String get wildShuffleHandsCardUnoInfo;

  /// No description provided for @wildDrawFourCardUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'wild draw four card'**
  String get wildDrawFourCardUnoInfo;

  /// No description provided for @skipsTheNextPlayersTurnUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'skips the next player\'s turn.'**
  String get skipsTheNextPlayersTurnUnoInfo;

  /// No description provided for @nextPlayerDrawsTwoCardsAndLosesTheirTurnUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'next player draws two cards and loses their turn.'**
  String get nextPlayerDrawsTwoCardsAndLosesTheirTurnUnoInfo;

  /// No description provided for @allowsThePlayerToChooseTheColorUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'allows the player to choose the color.'**
  String get allowsThePlayerToChooseTheColorUnoInfo;

  /// No description provided for @changesTheColorAndForcesTheNextPlayerToDrawUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'changes the color and forces the next player to draw four cards.'**
  String get changesTheColorAndForcesTheNextPlayerToDrawUnoInfo;

  /// No description provided for @swapHandsWithAnyPlayerAndChooseTheColorUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'swap hands with any player and choose the color.'**
  String get swapHandsWithAnyPlayerAndChooseTheColorUnoInfo;

  /// No description provided for @eachCardHasANumberFrom0To9WhichUnoInfo.
  ///
  /// In en, this message translates to:
  /// **'each card has a number from 0 to 9, which determines its value.'**
  String get eachCardHasANumberFrom0To9WhichUnoInfo;

  /// No description provided for @doublesTheValueOfALetterScrabbleInfo.
  ///
  /// In en, this message translates to:
  /// **'doubles the value of a letter'**
  String get doublesTheValueOfALetterScrabbleInfo;

  /// No description provided for @tripleTheValueOfALetterScrabbleInfo.
  ///
  /// In en, this message translates to:
  /// **'triple the value of a letter'**
  String get tripleTheValueOfALetterScrabbleInfo;

  /// No description provided for @bonusTileOrSpecialMarkerScrabbleInfo.
  ///
  /// In en, this message translates to:
  /// **'bonus tile or special marker'**
  String get bonusTileOrSpecialMarkerScrabbleInfo;

  /// No description provided for @doublesTheValueOfAnEntireWordScrabbleInfo.
  ///
  /// In en, this message translates to:
  /// **'doubles the value of an entire word'**
  String get doublesTheValueOfAnEntireWordScrabbleInfo;

  /// No description provided for @tripleTheValueOfAnEntireWordScrabbleInfo.
  ///
  /// In en, this message translates to:
  /// **'triple the value of an entire word'**
  String get tripleTheValueOfAnEntireWordScrabbleInfo;

  /// No description provided for @nextPlayerDraws1CardAndSkipsTurnUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'next player draws 1 card and skips turn.'**
  String get nextPlayerDraws1CardAndSkipsTurnUnoFlipInfo;

  /// No description provided for @drawOneUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'draw one'**
  String get drawOneUnoFlipInfo;

  /// No description provided for @flipCardUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'flip card'**
  String get flipCardUnoFlipInfo;

  /// No description provided for @flipsAllCardsToTheOppositeSideUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'flips all cards to the opposite side.'**
  String get flipsAllCardsToTheOppositeSideUnoFlipInfo;

  /// No description provided for @drawFiveUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'draw five'**
  String get drawFiveUnoFlipInfo;

  /// No description provided for @nextPlayerDraws5CardsAndSkipsTurnUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'next player draws 5 cards and skips turn.'**
  String get nextPlayerDraws5CardsAndSkipsTurnUnoFlipInfo;

  /// No description provided for @skipEveryoneCardUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'skip everyone card'**
  String get skipEveryoneCardUnoFlipInfo;

  /// No description provided for @skipsAllPlayersAndReturnsTurnToTheOriginalPlayerUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'skips all players and returns turn to the original player.'**
  String get skipsAllPlayersAndReturnsTurnToTheOriginalPlayerUnoFlipInfo;

  /// No description provided for @wildDrawColorUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'wild draw color'**
  String get wildDrawColorUnoFlipInfo;

  /// No description provided for @nextPlayerDrawsUntilTheyGetTheChosenColorUnoFlipInfo.
  ///
  /// In en, this message translates to:
  /// **'next player draws until they get the chosen color.'**
  String get nextPlayerDrawsUntilTheyGetTheChosenColorUnoFlipInfo;

  /// No description provided for @marksADeadCharacterInfo.
  ///
  /// In en, this message translates to:
  /// **'marks a dead character'**
  String get marksADeadCharacterInfo;

  /// No description provided for @charactersGenderMaleInfo.
  ///
  /// In en, this message translates to:
  /// **'character\'s gender: male'**
  String get charactersGenderMaleInfo;

  /// No description provided for @charactersGenderFemaleInfo.
  ///
  /// In en, this message translates to:
  /// **'character\'s gender: female'**
  String get charactersGenderFemaleInfo;

  /// No description provided for @cursed.
  ///
  /// In en, this message translates to:
  /// **'cursed'**
  String get cursed;

  /// No description provided for @clearance.
  ///
  /// In en, this message translates to:
  /// **'clearance'**
  String get clearance;

  /// No description provided for @indicatesAnActiveCurse.
  ///
  /// In en, this message translates to:
  /// **'indicates an active curse'**
  String get indicatesAnActiveCurse;

  /// No description provided for @possiblyTheRemovalOfCursesOrDebuffs.
  ///
  /// In en, this message translates to:
  /// **'possibly the removal of curses or debuffs'**
  String get possiblyTheRemovalOfCursesOrDebuffs;

  /// No description provided for @buffsOrDebuffsAffectingCharactersitemsInfo.
  ///
  /// In en, this message translates to:
  /// **'buffs or debuffs affecting characters/items'**
  String get buffsOrDebuffsAffectingCharactersitemsInfo;

  /// No description provided for @toAllWhoCreatedThe.
  ///
  /// In en, this message translates to:
  /// **'thanks to everyone who created'**
  String get toAllWhoCreatedThe;

  /// No description provided for @appreciation.
  ///
  /// In en, this message translates to:
  /// **'credits'**
  String get appreciation;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'play'**
  String get play;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'mode'**
  String get mode;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'edit'**
  String get edit;

  /// No description provided for @lowestScoreWins.
  ///
  /// In en, this message translates to:
  /// **'lowest score wins'**
  String get lowestScoreWins;

  /// No description provided for @highestScoreWins.
  ///
  /// In en, this message translates to:
  /// **'highest score wins'**
  String get highestScoreWins;

  /// No description provided for @multiplayer.
  ///
  /// In en, this message translates to:
  /// **'multiplayer'**
  String get multiplayer;

  /// No description provided for @singleplayer.
  ///
  /// In en, this message translates to:
  /// **'singleplayer'**
  String get singleplayer;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'score'**
  String get score;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'add'**
  String get add;

  /// No description provided for @playerName.
  ///
  /// In en, this message translates to:
  /// **'player name'**
  String get playerName;

  /// No description provided for @theNumberOfPlayersShouldBe.
  ///
  /// In en, this message translates to:
  /// **'the number of players should be'**
  String get theNumberOfPlayersShouldBe;

  /// No description provided for @gameUpTo.
  ///
  /// In en, this message translates to:
  /// **'game up to: '**
  String get gameUpTo;

  /// No description provided for @gameOver.
  ///
  /// In en, this message translates to:
  /// **'game over'**
  String get gameOver;

  /// No description provided for @continueGame.
  ///
  /// In en, this message translates to:
  /// **'continue game'**
  String get continueGame;

  /// No description provided for @newGameWithSamePlayers.
  ///
  /// In en, this message translates to:
  /// **'another round'**
  String get newGameWithSamePlayers;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'new game'**
  String get newGame;

  /// No description provided for @returnToMenu.
  ///
  /// In en, this message translates to:
  /// **'return to menu'**
  String get returnToMenu;

  /// No description provided for @winner.
  ///
  /// In en, this message translates to:
  /// **'winner: '**
  String get winner;

  /// No description provided for @youHaveAnUnfinishedGame.
  ///
  /// In en, this message translates to:
  /// **'you have an unfinished game'**
  String get youHaveAnUnfinishedGame;

  /// No description provided for @doReturn.
  ///
  /// In en, this message translates to:
  /// **'return'**
  String get doReturn;

  /// No description provided for @eachCardHasANumberFrom1To9Which.
  ///
  /// In en, this message translates to:
  /// **'each card has a number from 1 to 9, which determines its value.'**
  String get eachCardHasANumberFrom1To9Which;

  /// No description provided for @flipSide.
  ///
  /// In en, this message translates to:
  /// **'flip side'**
  String get flipSide;

  /// No description provided for @darkSideCardsAreReplacedWithLightOnesAndVice.
  ///
  /// In en, this message translates to:
  /// **'dark side cards are replaced with light ones and vice versa.'**
  String get darkSideCardsAreReplacedWithLightOnesAndVice;

  /// No description provided for @continueTitle.
  ///
  /// In en, this message translates to:
  /// **'continue'**
  String get continueTitle;

  /// No description provided for @adding.
  ///
  /// In en, this message translates to:
  /// **'adding'**
  String get adding;

  /// No description provided for @subtracting.
  ///
  /// In en, this message translates to:
  /// **'subtracting'**
  String get subtracting;

  /// No description provided for @moveHistory.
  ///
  /// In en, this message translates to:
  /// **'move history'**
  String get moveHistory;

  /// No description provided for @wordModifier.
  ///
  /// In en, this message translates to:
  /// **'word modifier: '**
  String get wordModifier;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'skip'**
  String get skip;

  /// No description provided for @x2Word.
  ///
  /// In en, this message translates to:
  /// **'x2 wd'**
  String get x2Word;

  /// No description provided for @x3Word.
  ///
  /// In en, this message translates to:
  /// **'x3 wd'**
  String get x3Word;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'menu'**
  String get menu;

  /// No description provided for @couldNotLaunch.
  ///
  /// In en, this message translates to:
  /// **'could not launch'**
  String get couldNotLaunch;

  /// No description provided for @shareWithFriedns.
  ///
  /// In en, this message translates to:
  /// **'share with friedns'**
  String get shareWithFriedns;

  /// No description provided for @boardBuddyIsYourUltimateBoardGameCompanion.
  ///
  /// In en, this message translates to:
  /// **'board buddy is your ultimate board game companion'**
  String get boardBuddyIsYourUltimateBoardGameCompanion;

  /// No description provided for @bingo.
  ///
  /// In en, this message translates to:
  /// **'bingo'**
  String get bingo;

  /// No description provided for @score50ExtraPointsForUsingAll7Tiles.
  ///
  /// In en, this message translates to:
  /// **'score 50 extra points for using all 7 tiles'**
  String get score50ExtraPointsForUsingAll7Tiles;

  /// No description provided for @keepAwakeMode.
  ///
  /// In en, this message translates to:
  /// **'keep awake mode'**
  String get keepAwakeMode;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'on'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'off'**
  String get off;

  /// No description provided for @myOtherApps.
  ///
  /// In en, this message translates to:
  /// **'my other apps'**
  String get myOtherApps;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'german'**
  String get german;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'french'**
  String get french;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'spanish'**
  String get spanish;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'options'**
  String get options;

  /// No description provided for @contractResolution.
  ///
  /// In en, this message translates to:
  /// **'contract resolution:'**
  String get contractResolution;

  /// No description provided for @marriage.
  ///
  /// In en, this message translates to:
  /// **'marriage:'**
  String get marriage;

  /// No description provided for @biddingPhase.
  ///
  /// In en, this message translates to:
  /// **'bidding phase:'**
  String get biddingPhase;

  /// No description provided for @thousandGoal.
  ///
  /// In en, this message translates to:
  /// **'the goal is to be the first player to reach 1000 points by winning tricks in a bidding game. players bid on how many points they can score, then try to fulfill their contract.'**
  String get thousandGoal;

  /// No description provided for @thousandPreparationOne.
  ///
  /// In en, this message translates to:
  /// **'use a 24-card deck: 9, 10, jack, queen, king, ace of all four suits.'**
  String get thousandPreparationOne;

  /// No description provided for @thousandPreparationTwo.
  ///
  /// In en, this message translates to:
  /// **'deal 7 cards to each player (for 3 players), or 8 cards (for 2 players).'**
  String get thousandPreparationTwo;

  /// No description provided for @thousandPreparationThree.
  ///
  /// In en, this message translates to:
  /// **'place 3 cards face down in the center as the talon (widow).'**
  String get thousandPreparationThree;

  /// No description provided for @thousandBiddingPhaseOne.
  ///
  /// In en, this message translates to:
  /// **'starting with the player after the dealer, players bid on how many points they think they can score (minimum bid is 100). each bid must be higher than the previous bid (in increments of 5 or 10).'**
  String get thousandBiddingPhaseOne;

  /// No description provided for @thousandBiddingPhaseTwo.
  ///
  /// In en, this message translates to:
  /// **'players can pass if they don\'t want to bid higher.'**
  String get thousandBiddingPhaseTwo;

  /// No description provided for @thousandBiddingPhaseThree.
  ///
  /// In en, this message translates to:
  /// **'the player with the highest bid wins the auction, takes the talon, and declares trump suit. the bidder discards 3 cards face down (but keeps their point value).'**
  String get thousandBiddingPhaseThree;

  /// No description provided for @thousandMarriageOne.
  ///
  /// In en, this message translates to:
  /// **'a marriage is a king and queen of the same suit in your hand.'**
  String get thousandMarriageOne;

  /// No description provided for @thousandMarriageTwo.
  ///
  /// In en, this message translates to:
  /// **'trump marriage: 100 points (must be declared when playing the first card of the pair).'**
  String get thousandMarriageTwo;

  /// No description provided for @thousandMarriageThree.
  ///
  /// In en, this message translates to:
  /// **'non-trump marriage: 80 points (same rule applies).'**
  String get thousandMarriageThree;

  /// No description provided for @thousandMarriageFour.
  ///
  /// In en, this message translates to:
  /// **'you can only score marriages if you win at least one trick.'**
  String get thousandMarriageFour;

  /// No description provided for @thousandGameTurnTitleOne.
  ///
  /// In en, this message translates to:
  /// **'the bidder leads the first trick by playing any card. other players must follow suit if possible. if they cannot, they must play a trump card if they have one.'**
  String get thousandGameTurnTitleOne;

  /// No description provided for @thousandGameTurnTitleTwo.
  ///
  /// In en, this message translates to:
  /// **'the highest card of the led suit wins, unless a trump is played. the highest trump wins.'**
  String get thousandGameTurnTitleTwo;

  /// No description provided for @thousandGameTurnTitleThree.
  ///
  /// In en, this message translates to:
  /// **'the winner of the trick leads the next trick. continue until all cards are played.'**
  String get thousandGameTurnTitleThree;

  /// No description provided for @ace11Points.
  ///
  /// In en, this message translates to:
  /// **'ace: 11 points'**
  String get ace11Points;

  /// No description provided for @ten10Points.
  ///
  /// In en, this message translates to:
  /// **'ten: 10 points'**
  String get ten10Points;

  /// No description provided for @king4Points.
  ///
  /// In en, this message translates to:
  /// **'king: 4 points'**
  String get king4Points;

  /// No description provided for @queen3Points.
  ///
  /// In en, this message translates to:
  /// **'queen: 3 points'**
  String get queen3Points;

  /// No description provided for @jack2Points.
  ///
  /// In en, this message translates to:
  /// **'jack: 2 points'**
  String get jack2Points;

  /// No description provided for @nine0Points.
  ///
  /// In en, this message translates to:
  /// **'nine: 0 points'**
  String get nine0Points;

  /// No description provided for @thousandTotalPoints.
  ///
  /// In en, this message translates to:
  /// **'total points in deck: 120. add marriage bonuses if applicable.'**
  String get thousandTotalPoints;

  /// No description provided for @thousandContractResolutionOne.
  ///
  /// In en, this message translates to:
  /// **'if the bidder scores at least their bid amount: they add their actual score to their total.'**
  String get thousandContractResolutionOne;

  /// No description provided for @thousandContractResolutionTwo.
  ///
  /// In en, this message translates to:
  /// **'if the bidder fails to meet their bid: their bid amount is subtracted from their total (they can go negative).'**
  String get thousandContractResolutionTwo;

  /// No description provided for @thousandContractResolutionThree.
  ///
  /// In en, this message translates to:
  /// **'other players add the points from tricks they won to their totals.'**
  String get thousandContractResolutionThree;

  /// No description provided for @thousandSpecialRulesTitleOne.
  ///
  /// In en, this message translates to:
  /// **'barrel rule: if a player reaches 880+ points, they are \"on the barrel\" and must score exactly to 1000, or else drop back to 880.'**
  String get thousandSpecialRulesTitleOne;

  /// No description provided for @thousandSpecialRulesTitleTwo.
  ///
  /// In en, this message translates to:
  /// **'some variants require exactly 1000 points to win. going over resets you to 880 or previous score.'**
  String get thousandSpecialRulesTitleTwo;

  /// No description provided for @thousandVictoryRule.
  ///
  /// In en, this message translates to:
  /// **'the first player to reach 1000 points (or exactly 1000, depending on house rules) wins the game.'**
  String get thousandVictoryRule;

  /// No description provided for @currentCount.
  ///
  /// In en, this message translates to:
  /// **'current count:'**
  String get currentCount;

  /// No description provided for @currentBet.
  ///
  /// In en, this message translates to:
  /// **'current bet:'**
  String get currentBet;

  /// No description provided for @pass.
  ///
  /// In en, this message translates to:
  /// **'pass'**
  String get pass;

  /// No description provided for @ace.
  ///
  /// In en, this message translates to:
  /// **'ace'**
  String get ace;

  /// No description provided for @king.
  ///
  /// In en, this message translates to:
  /// **'king'**
  String get king;

  /// No description provided for @queen.
  ///
  /// In en, this message translates to:
  /// **'queen'**
  String get queen;

  /// No description provided for @jack.
  ///
  /// In en, this message translates to:
  /// **'jack'**
  String get jack;

  /// No description provided for @didYouEnter.
  ///
  /// In en, this message translates to:
  /// **'did reach'**
  String get didYouEnter;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'no'**
  String get no;

  /// No description provided for @yourBet.
  ///
  /// In en, this message translates to:
  /// **'your bet'**
  String get yourBet;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'clear'**
  String get clear;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'confirm'**
  String get confirm;

  /// No description provided for @pointsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'points confirmed'**
  String get pointsConfirmed;

  /// No description provided for @whoGoesFirst.
  ///
  /// In en, this message translates to:
  /// **'who deals first?'**
  String get whoGoesFirst;

  /// No description provided for @didPlayerReachBid.
  ///
  /// In en, this message translates to:
  /// **'did {playerName} reach their bid ({winningBid} points)?'**
  String didPlayerReachBid(String playerName, int winningBid);

  /// No description provided for @playerOnBarrel.
  ///
  /// In en, this message translates to:
  /// **'player on barrel:'**
  String get playerOnBarrel;

  /// No description provided for @playersOnBarrel.
  ///
  /// In en, this message translates to:
  /// **'players on barrel:'**
  String get playersOnBarrel;

  /// No description provided for @catan.
  ///
  /// In en, this message translates to:
  /// **'catan'**
  String get catan;

  /// No description provided for @catanGameGoal.
  ///
  /// In en, this message translates to:
  /// **'be the first player to reach 10 victory points by building settlements, cities, roads, and earning special cards.'**
  String get catanGameGoal;

  /// No description provided for @catanComponentsOne.
  ///
  /// In en, this message translates to:
  /// **'19 terrain hexes (4 forest, 4 grain, 4 pasture, 3 mountains, 3 hills, 1 desert)'**
  String get catanComponentsOne;

  /// No description provided for @catanComponentsTwo.
  ///
  /// In en, this message translates to:
  /// **'6 sea frame pieces'**
  String get catanComponentsTwo;

  /// No description provided for @catanComponentsThree.
  ///
  /// In en, this message translates to:
  /// **'9 harbor pieces'**
  String get catanComponentsThree;

  /// No description provided for @catanComponentsFour.
  ///
  /// In en, this message translates to:
  /// **'18 number tokens'**
  String get catanComponentsFour;

  /// No description provided for @catanComponentsFive.
  ///
  /// In en, this message translates to:
  /// **'95 resource cards (19 each: lumber, brick, wool, grain, ore)'**
  String get catanComponentsFive;

  /// No description provided for @catanComponentsSix.
  ///
  /// In en, this message translates to:
  /// **'25 development cards'**
  String get catanComponentsSix;

  /// No description provided for @catanComponentsSeven.
  ///
  /// In en, this message translates to:
  /// **'player pieces: 5 settlements, 4 cities, 15 roads per player'**
  String get catanComponentsSeven;

  /// No description provided for @catanComponentsEight.
  ///
  /// In en, this message translates to:
  /// **'2 special cards: longest road, largest army'**
  String get catanComponentsEight;

  /// No description provided for @catanComponentsNine.
  ///
  /// In en, this message translates to:
  /// **'1 robber, 2 dice'**
  String get catanComponentsNine;

  /// No description provided for @catanPreparationOne.
  ///
  /// In en, this message translates to:
  /// **'assemble the board with terrain hexes inside the sea frame'**
  String get catanPreparationOne;

  /// No description provided for @catanPreparationTwo.
  ///
  /// In en, this message translates to:
  /// **'place number tokens on hexes (except desert)'**
  String get catanPreparationTwo;

  /// No description provided for @catanPreparationThree.
  ///
  /// In en, this message translates to:
  /// **'place the robber on the desert hex'**
  String get catanPreparationThree;

  /// No description provided for @catanPreparationFour.
  ///
  /// In en, this message translates to:
  /// **'each player places 2 settlements and 2 roads in reverse turn order'**
  String get catanPreparationFour;

  /// No description provided for @resources.
  ///
  /// In en, this message translates to:
  /// **'resources:'**
  String get resources;

  /// No description provided for @catanResourcesOne.
  ///
  /// In en, this message translates to:
  /// **'forest – lumber (wood)'**
  String get catanResourcesOne;

  /// No description provided for @catanResourcesTwo.
  ///
  /// In en, this message translates to:
  /// **'hills – brick (clay)'**
  String get catanResourcesTwo;

  /// No description provided for @catanResourcesThree.
  ///
  /// In en, this message translates to:
  /// **'pasture – wool (sheep)'**
  String get catanResourcesThree;

  /// No description provided for @catanResourcesFour.
  ///
  /// In en, this message translates to:
  /// **'fields – grain (wheat)'**
  String get catanResourcesFour;

  /// No description provided for @catanResourcesFive.
  ///
  /// In en, this message translates to:
  /// **'mountains – ore'**
  String get catanResourcesFive;

  /// No description provided for @catanResourcesSix.
  ///
  /// In en, this message translates to:
  /// **'desert – no resources'**
  String get catanResourcesSix;

  /// No description provided for @catanGameTurnOne.
  ///
  /// In en, this message translates to:
  /// **'roll dice: all players with settlements/cities on hexes matching the number receive resources'**
  String get catanGameTurnOne;

  /// No description provided for @catanGameTurnTwo.
  ///
  /// In en, this message translates to:
  /// **'trade: exchange resources with other players or use harbors (4:1 or special rates)'**
  String get catanGameTurnTwo;

  /// No description provided for @catanGameTurnThree.
  ///
  /// In en, this message translates to:
  /// **'build: spend resources to construct roads, settlements, cities, or buy development cards'**
  String get catanGameTurnThree;

  /// No description provided for @buildingCosts.
  ///
  /// In en, this message translates to:
  /// **'building costs:'**
  String get buildingCosts;

  /// No description provided for @catanBuildingCostsOne.
  ///
  /// In en, this message translates to:
  /// **'road: 1 lumber + 1 brick'**
  String get catanBuildingCostsOne;

  /// No description provided for @catanBuildingCostsTwo.
  ///
  /// In en, this message translates to:
  /// **'settlement: 1 lumber + 1 brick + 1 wool + 1 grain (1)'**
  String get catanBuildingCostsTwo;

  /// No description provided for @catanBuildingCostsThree.
  ///
  /// In en, this message translates to:
  /// **'city (upgrade): 2 grain + 3 ore (2)'**
  String get catanBuildingCostsThree;

  /// No description provided for @catanBuildingCostsFour.
  ///
  /// In en, this message translates to:
  /// **'development card: 1 wool + 1 grain + 1 ore'**
  String get catanBuildingCostsFour;

  /// No description provided for @developmentCards.
  ///
  /// In en, this message translates to:
  /// **'development cards:'**
  String get developmentCards;

  /// No description provided for @catanDevelopmentCardsOne.
  ///
  /// In en, this message translates to:
  /// **'knight (14): move robber, steal 1 resource from adjacent player'**
  String get catanDevelopmentCardsOne;

  /// No description provided for @catanDevelopmentCardsTwo.
  ///
  /// In en, this message translates to:
  /// **'victory point (5): worth 1, keep hidden until winning'**
  String get catanDevelopmentCardsTwo;

  /// No description provided for @catanDevelopmentCardsThree.
  ///
  /// In en, this message translates to:
  /// **'road building (2): build 2 roads for free'**
  String get catanDevelopmentCardsThree;

  /// No description provided for @catanDevelopmentCardsFour.
  ///
  /// In en, this message translates to:
  /// **'monopoly (2): name a resource, all players give you theirs'**
  String get catanDevelopmentCardsFour;

  /// No description provided for @theRobberRolling7.
  ///
  /// In en, this message translates to:
  /// **'the robber (rolling 7):'**
  String get theRobberRolling7;

  /// No description provided for @catanTheRobberRolling7One.
  ///
  /// In en, this message translates to:
  /// **'any player with more than 7 cards must discard half (rounded down)'**
  String get catanTheRobberRolling7One;

  /// No description provided for @catanTheRobberRolling7Two.
  ///
  /// In en, this message translates to:
  /// **'move the robber to any hex (except desert)'**
  String get catanTheRobberRolling7Two;

  /// No description provided for @catanTheRobberRolling7Three.
  ///
  /// In en, this message translates to:
  /// **'steal 1 random resource from a player with a settlement/city on that hex'**
  String get catanTheRobberRolling7Three;

  /// No description provided for @catanTheRobberRolling7Four.
  ///
  /// In en, this message translates to:
  /// **'the blocked hex produces no resources while robber is there'**
  String get catanTheRobberRolling7Four;

  /// No description provided for @specialCards2VpEach.
  ///
  /// In en, this message translates to:
  /// **'special cards (2 each):'**
  String get specialCards2VpEach;

  /// No description provided for @catanSpecialCards2VpEachOne.
  ///
  /// In en, this message translates to:
  /// **'longest road: first player with 5+ continuous roads (can be stolen)'**
  String get catanSpecialCards2VpEachOne;

  /// No description provided for @catanSpecialCards2VpEachTwo.
  ///
  /// In en, this message translates to:
  /// **'largest army: first player with 3+ played knight cards (can be stolen)'**
  String get catanSpecialCards2VpEachTwo;

  /// No description provided for @buildingRules.
  ///
  /// In en, this message translates to:
  /// **'building rules:'**
  String get buildingRules;

  /// No description provided for @catanBuildingRulesOne.
  ///
  /// In en, this message translates to:
  /// **'roads must connect to your existing roads, settlements, or cities'**
  String get catanBuildingRulesOne;

  /// No description provided for @catanBuildingRulesTwo.
  ///
  /// In en, this message translates to:
  /// **'settlements must be at least 2 intersections away from any other settlement/city'**
  String get catanBuildingRulesTwo;

  /// No description provided for @catanBuildingRulesThree.
  ///
  /// In en, this message translates to:
  /// **'settlements must connect to your road network'**
  String get catanBuildingRulesThree;

  /// No description provided for @catanBuildingRulesFour.
  ///
  /// In en, this message translates to:
  /// **'cities replace existing settlements'**
  String get catanBuildingRulesFour;

  /// No description provided for @trading.
  ///
  /// In en, this message translates to:
  /// **'trading:'**
  String get trading;

  /// No description provided for @catanTradingOne.
  ///
  /// In en, this message translates to:
  /// **'domestic trade: negotiate any exchange with other players on your turn'**
  String get catanTradingOne;

  /// No description provided for @catanTradingTwo.
  ///
  /// In en, this message translates to:
  /// **'maritime trade: 4:1 with bank (any 4 same resources for 1)'**
  String get catanTradingTwo;

  /// No description provided for @catanTradingThree.
  ///
  /// In en, this message translates to:
  /// **'harbor trade: 3:1 generic or 2:1 specific resource harbors'**
  String get catanTradingThree;

  /// No description provided for @catanScoringOne.
  ///
  /// In en, this message translates to:
  /// **'settlement: 1'**
  String get catanScoringOne;

  /// No description provided for @catanScoringTwo.
  ///
  /// In en, this message translates to:
  /// **'city: 2'**
  String get catanScoringTwo;

  /// No description provided for @catanScoringThree.
  ///
  /// In en, this message translates to:
  /// **'longest road: 2'**
  String get catanScoringThree;

  /// No description provided for @catanScoringFour.
  ///
  /// In en, this message translates to:
  /// **'largest army: 2'**
  String get catanScoringFour;

  /// No description provided for @catanScoringFive.
  ///
  /// In en, this message translates to:
  /// **'victory point cards: 1 each'**
  String get catanScoringFive;

  /// No description provided for @catanVictoryRule.
  ///
  /// In en, this message translates to:
  /// **'the first player to reach 10 victory points on their turn wins the game. you must announce your victory on your turn.'**
  String get catanVictoryRule;

  /// No description provided for @catanTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'catan® is a trademark of catan gmbh.'**
  String get catanTrademarkNotice;

  /// No description provided for @wordIsTooLongMaximum15LettersAllowed.
  ///
  /// In en, this message translates to:
  /// **'word is too long. maximum 15 letters allowed'**
  String get wordIsTooLongMaximum15LettersAllowed;

  /// No description provided for @settlement.
  ///
  /// In en, this message translates to:
  /// **'settlement'**
  String get settlement;

  /// No description provided for @buildANewSettlementOnAnIntersection.
  ///
  /// In en, this message translates to:
  /// **'build a new settlement on an intersection'**
  String get buildANewSettlementOnAnIntersection;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'city'**
  String get city;

  /// No description provided for @upgradeASettlementToACity1Point.
  ///
  /// In en, this message translates to:
  /// **'upgrade a settlement to a city (+1 point)'**
  String get upgradeASettlementToACity1Point;

  /// No description provided for @victoryPointCard.
  ///
  /// In en, this message translates to:
  /// **'victory point card'**
  String get victoryPointCard;

  /// No description provided for @developmentCardWorth1VictoryPoint.
  ///
  /// In en, this message translates to:
  /// **'development card worth 1 victory point'**
  String get developmentCardWorth1VictoryPoint;

  /// No description provided for @longestRoad.
  ///
  /// In en, this message translates to:
  /// **'longest road'**
  String get longestRoad;

  /// No description provided for @awardedToThePlayerWith5ConnectedRoads.
  ///
  /// In en, this message translates to:
  /// **'awarded to the player with 5+ connected roads'**
  String get awardedToThePlayerWith5ConnectedRoads;

  /// No description provided for @largestArmy.
  ///
  /// In en, this message translates to:
  /// **'largest army'**
  String get largestArmy;

  /// No description provided for @awardedToThePlayerWith3KnightCardsPlayed.
  ///
  /// In en, this message translates to:
  /// **'awarded to the player with 3+ knight cards played'**
  String get awardedToThePlayerWith3KnightCardsPlayed;

  /// No description provided for @mapGenerator.
  ///
  /// In en, this message translates to:
  /// **'map generator'**
  String get mapGenerator;

  /// No description provided for @rollDiceLocale.
  ///
  /// In en, this message translates to:
  /// **'roll dice'**
  String get rollDiceLocale;

  /// No description provided for @seaSaltPaper.
  ///
  /// In en, this message translates to:
  /// **'sea salt & paper'**
  String get seaSaltPaper;

  /// No description provided for @seaSaltPaperGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'collect cards to form combinations and score points. be the first to reach the target score by strategically ending rounds.'**
  String get seaSaltPaperGameObjectiveDescription;

  /// No description provided for @seaSaltPaperPreparationShuffle.
  ///
  /// In en, this message translates to:
  /// **'shuffle all cards and place the deck face down in the center.'**
  String get seaSaltPaperPreparationShuffle;

  /// No description provided for @seaSaltPaperPreparationDiscard.
  ///
  /// In en, this message translates to:
  /// **'flip two cards face-up next to the deck to form two discard piles.'**
  String get seaSaltPaperPreparationDiscard;

  /// No description provided for @seaSaltPaperPreparationStartPlayer.
  ///
  /// In en, this message translates to:
  /// **'choose a starting player.'**
  String get seaSaltPaperPreparationStartPlayer;

  /// No description provided for @seaSaltPaperTurnDescription.
  ///
  /// In en, this message translates to:
  /// **'on your turn, choose one of two actions:'**
  String get seaSaltPaperTurnDescription;

  /// No description provided for @seaSaltPaperTurnDrawTwo.
  ///
  /// In en, this message translates to:
  /// **'draw two cards from the deck, keep one, and place the other face-up on a discard pile.'**
  String get seaSaltPaperTurnDrawTwo;

  /// No description provided for @seaSaltPaperTurnTakeDiscard.
  ///
  /// In en, this message translates to:
  /// **'take the top card from one of the discard piles.'**
  String get seaSaltPaperTurnTakeDiscard;

  /// No description provided for @seaSaltPaperDuoCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'duo cards:'**
  String get seaSaltPaperDuoCardsTitle;

  /// No description provided for @seaSaltPaperDuoCardsDescription.
  ///
  /// In en, this message translates to:
  /// **'after your action, you may play matching pairs to trigger special effects:'**
  String get seaSaltPaperDuoCardsDescription;

  /// No description provided for @seaSaltPaperDuoCrab.
  ///
  /// In en, this message translates to:
  /// **'crab duo: look through one discard pile and take any card.'**
  String get seaSaltPaperDuoCrab;

  /// No description provided for @seaSaltPaperDuoBoat.
  ///
  /// In en, this message translates to:
  /// **'boat duo: take another turn immediately.'**
  String get seaSaltPaperDuoBoat;

  /// No description provided for @seaSaltPaperDuoFish.
  ///
  /// In en, this message translates to:
  /// **'fish duo: draw the top card from the deck.'**
  String get seaSaltPaperDuoFish;

  /// No description provided for @seaSaltPaperDuoShark.
  ///
  /// In en, this message translates to:
  /// **'shark + swimmer duo: steal one card from an opponent\'s hand.'**
  String get seaSaltPaperDuoShark;

  /// No description provided for @seaSaltPaperEndRoundTitle.
  ///
  /// In en, this message translates to:
  /// **'ending the round:'**
  String get seaSaltPaperEndRoundTitle;

  /// No description provided for @seaSaltPaperEndRoundDescription.
  ///
  /// In en, this message translates to:
  /// **'when you have 7 or more points, you may end the round by choosing:'**
  String get seaSaltPaperEndRoundDescription;

  /// No description provided for @seaSaltPaperStopOption.
  ///
  /// In en, this message translates to:
  /// **'stop: the round ends immediately. all players score their cards.'**
  String get seaSaltPaperStopOption;

  /// No description provided for @seaSaltPaperLastChanceOption.
  ///
  /// In en, this message translates to:
  /// **'last chance: each opponent gets one more turn. if you still have the highest score, gain bonus points equal to your color majority. if someone beats you, you only score your color majority.'**
  String get seaSaltPaperLastChanceOption;

  /// No description provided for @seaSaltPaperScoringTitle.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get seaSaltPaperScoringTitle;

  /// No description provided for @seaSaltPaperScoringPairs.
  ///
  /// In en, this message translates to:
  /// **'pairs and combinations score points based on their type.'**
  String get seaSaltPaperScoringPairs;

  /// No description provided for @seaSaltPaperScoringCollections.
  ///
  /// In en, this message translates to:
  /// **'collections (shells, penguins, octopuses) score more with more cards.'**
  String get seaSaltPaperScoringCollections;

  /// No description provided for @seaSaltPaperScoringColorMajority.
  ///
  /// In en, this message translates to:
  /// **'color majority: 1 bonus point per card of your most common color.'**
  String get seaSaltPaperScoringColorMajority;

  /// No description provided for @seaSaltPaperScoringMermaid.
  ///
  /// In en, this message translates to:
  /// **'mermaid: collecting all 4 mermaid cards wins the game instantly!'**
  String get seaSaltPaperScoringMermaid;

  /// No description provided for @seaSaltPaperVictory2Players.
  ///
  /// In en, this message translates to:
  /// **'2 players: first to 40 points wins.'**
  String get seaSaltPaperVictory2Players;

  /// No description provided for @seaSaltPaperVictory3Players.
  ///
  /// In en, this message translates to:
  /// **'3 players: first to 35 points wins.'**
  String get seaSaltPaperVictory3Players;

  /// No description provided for @seaSaltPaperVictory4Players.
  ///
  /// In en, this message translates to:
  /// **'4 players: first to 30 points wins.'**
  String get seaSaltPaperVictory4Players;

  /// No description provided for @seaSaltPaperTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'sea salt & paper® is a trademark of studio bombyx. designed by bruno cathala and théo rivière.'**
  String get seaSaltPaperTrademarkNotice;

  /// No description provided for @seaSaltPaperShells.
  ///
  /// In en, this message translates to:
  /// **'shells'**
  String get seaSaltPaperShells;

  /// No description provided for @seaSaltPaperOctopuses.
  ///
  /// In en, this message translates to:
  /// **'octopuses'**
  String get seaSaltPaperOctopuses;

  /// No description provided for @seaSaltPaperPenguins.
  ///
  /// In en, this message translates to:
  /// **'penguins'**
  String get seaSaltPaperPenguins;

  /// No description provided for @seaSaltPaperSailors.
  ///
  /// In en, this message translates to:
  /// **'sailors'**
  String get seaSaltPaperSailors;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'collection'**
  String get collection;

  /// No description provided for @colorMajority.
  ///
  /// In en, this message translates to:
  /// **'color majority'**
  String get colorMajority;

  /// No description provided for @enterNumberOfCards.
  ///
  /// In en, this message translates to:
  /// **'enter the number of cards of your most common color'**
  String get enterNumberOfCards;

  /// No description provided for @card.
  ///
  /// In en, this message translates to:
  /// **'card'**
  String get card;

  /// No description provided for @cards.
  ///
  /// In en, this message translates to:
  /// **'cards'**
  String get cards;

  /// No description provided for @collectsFourMermaids.
  ///
  /// In en, this message translates to:
  /// **'collects 4 mermaids and wins!'**
  String get collectsFourMermaids;

  /// No description provided for @numberButtons.
  ///
  /// In en, this message translates to:
  /// **'number buttons'**
  String get numberButtons;

  /// No description provided for @numberButtonsDescription.
  ///
  /// In en, this message translates to:
  /// **'use for base cards (crab, boat, fish, shark, swimmer, sailor, captain, lighthouse) and their combinations. press the button matching your total points.'**
  String get numberButtonsDescription;

  /// No description provided for @mermaidVictory.
  ///
  /// In en, this message translates to:
  /// **'mermaid victory'**
  String get mermaidVictory;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'(custom)'**
  String get custom;

  /// No description provided for @unoZero.
  ///
  /// In en, this message translates to:
  /// **'uno zero'**
  String get unoZero;

  /// No description provided for @unoZeroActionDoubleDrawTwo.
  ///
  /// In en, this message translates to:
  /// **'double draw 2: choose two players to add one column of 2 cards each, or one player to add two columns. nobody loses a turn.'**
  String get unoZeroActionDoubleDrawTwo;

  /// No description provided for @unoZeroActionDrawTwo.
  ///
  /// In en, this message translates to:
  /// **'draw 2: the next player adds 2 face-down cards as a new column and loses a turn.'**
  String get unoZeroActionDrawTwo;

  /// No description provided for @unoZeroActionInGrid.
  ///
  /// In en, this message translates to:
  /// **'action cards take effect only as the top card of the discard pile. in a grid they count the points printed on the card.'**
  String get unoZeroActionInGrid;

  /// No description provided for @unoZeroActionReverse.
  ///
  /// In en, this message translates to:
  /// **'reverse: reverse the direction of play.'**
  String get unoZeroActionReverse;

  /// No description provided for @unoZeroActionSkip.
  ///
  /// In en, this message translates to:
  /// **'skip: the next player loses a turn.'**
  String get unoZeroActionSkip;

  /// No description provided for @unoZeroClearColumn.
  ///
  /// In en, this message translates to:
  /// **'if both cards in a vertical column match by colour or number, you may discard that column.'**
  String get unoZeroClearColumn;

  /// No description provided for @unoZeroClearColumnTitle.
  ///
  /// In en, this message translates to:
  /// **'columns:'**
  String get unoZeroClearColumnTitle;

  /// No description provided for @unoZeroEndRound.
  ///
  /// In en, this message translates to:
  /// **'a round ends when one player has every card face up. everyone flips the rest, clears matching columns, and adds up the cards left. a cleared grid scores 0. the lowest score starts the next round.'**
  String get unoZeroEndRound;

  /// No description provided for @unoZeroEndRoundTitle.
  ///
  /// In en, this message translates to:
  /// **'end of the round:'**
  String get unoZeroEndRoundTitle;

  /// No description provided for @unoZeroGameObjectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'score as few points as you can. a standard match lasts 9 rounds, and the match ends after the number of rounds chosen at the start. the lowest total wins.'**
  String get unoZeroGameObjectiveDescription;

  /// No description provided for @unoZeroHistory.
  ///
  /// In en, this message translates to:
  /// **'history'**
  String get unoZeroHistory;

  /// No description provided for @unoZeroLeading.
  ///
  /// In en, this message translates to:
  /// **'leading'**
  String get unoZeroLeading;

  /// No description provided for @unoZeroOk.
  ///
  /// In en, this message translates to:
  /// **'ok'**
  String get unoZeroOk;

  /// No description provided for @unoZeroPreparationDeal.
  ///
  /// In en, this message translates to:
  /// **'deal 6 cards face down to each player. the rest are the draw pile. flip the top card to start the discard pile. if it is an action card, ignore it and flip another.'**
  String get unoZeroPreparationDeal;

  /// No description provided for @unoZeroPreparationFirstPlayer.
  ///
  /// In en, this message translates to:
  /// **'the player to the left of the dealer starts. play begins clockwise.'**
  String get unoZeroPreparationFirstPlayer;

  /// No description provided for @unoZeroPreparationGrid.
  ///
  /// In en, this message translates to:
  /// **'arrange the 6 cards in a 2×3 grid, face down. each player flips one card face up.'**
  String get unoZeroPreparationGrid;

  /// No description provided for @unoZeroRoundLeft.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get unoZeroRoundLeft;

  /// No description provided for @unoZeroRounds.
  ///
  /// In en, this message translates to:
  /// **'rounds'**
  String get unoZeroRounds;

  /// No description provided for @unoZeroScoringNumbers.
  ///
  /// In en, this message translates to:
  /// **'number cards 0–6 score their face value.'**
  String get unoZeroScoringNumbers;

  /// No description provided for @unoZeroScoringTitle.
  ///
  /// In en, this message translates to:
  /// **'scoring:'**
  String get unoZeroScoringTitle;

  /// No description provided for @unoZeroThisRound.
  ///
  /// In en, this message translates to:
  /// **'this round'**
  String get unoZeroThisRound;

  /// No description provided for @unoZeroTied.
  ///
  /// In en, this message translates to:
  /// **'tied'**
  String get unoZeroTied;

  /// No description provided for @unoZeroTrademarkNotice.
  ///
  /// In en, this message translates to:
  /// **'uno zero® / uno golf® is a registered trademark of mattel.'**
  String get unoZeroTrademarkNotice;

  /// No description provided for @unoZeroTurnDiscardPile.
  ///
  /// In en, this message translates to:
  /// **'from the discard pile, you must place the card into your grid.'**
  String get unoZeroTurnDiscardPile;

  /// No description provided for @unoZeroTurnDraw.
  ///
  /// In en, this message translates to:
  /// **'on your turn, take the top card of the draw pile or the discard pile.'**
  String get unoZeroTurnDraw;

  /// No description provided for @unoZeroTurnKeep.
  ///
  /// In en, this message translates to:
  /// **'from the draw pile, keep the card and swap it with any card in your grid, or discard it and flip one face-down card.'**
  String get unoZeroTurnKeep;

  /// No description provided for @unoZeroUnoCall.
  ///
  /// In en, this message translates to:
  /// **'with one face-down card left, call uno. if you are caught before the next turn, add 2 face-down cards as a new column.'**
  String get unoZeroUnoCall;

  /// No description provided for @unoZeroUnoCallTitle.
  ///
  /// In en, this message translates to:
  /// **'uno:'**
  String get unoZeroUnoCallTitle;

  /// No description provided for @unoZeroVictory.
  ///
  /// In en, this message translates to:
  /// **'the lowest total wins after the chosen number of rounds. the usual length is 9. if several players share that lowest total, the game is a tie.'**
  String get unoZeroVictory;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'it',
        'ja',
        'ko',
        'ru',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return SDe();
    case 'en':
      return SEn();
    case 'es':
      return SEs();
    case 'fr':
      return SFr();
    case 'hi':
      return SHi();
    case 'it':
      return SIt();
    case 'ja':
      return SJa();
    case 'ko':
      return SKo();
    case 'ru':
      return SRu();
    case 'zh':
      return SZh();
  }

  throw FlutterError(
      'S.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
