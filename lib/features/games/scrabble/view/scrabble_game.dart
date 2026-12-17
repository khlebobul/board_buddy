import 'package:board_buddy/config/constants/app_constants.dart';
import 'package:board_buddy/config/theme/app_theme.dart';
import 'package:board_buddy/features/games/common/utils/game_end_modal_helper.dart';
import 'package:board_buddy/features/games/scrabble/bloc/scrabble_bloc.dart';
import 'package:board_buddy/features/games/scrabble/widgets/info_scrabble_dialog_widget.dart';
import 'package:board_buddy/features/games/scrabble/widgets/scrabble_word_input_widget.dart';
import 'package:board_buddy/l10n/l10n.dart';
import 'package:board_buddy/shared/models/player_model.dart';
import 'package:board_buddy/shared/widgets/ui/bottom_game_widget.dart';
import 'package:board_buddy/shared/widgets/ui/custom_app_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// scrabble game screen
class ScrabbleGame extends StatefulWidget {
  final List<Player>? players;

  const ScrabbleGame({
    super.key,
    this.players,
  });

  @override
  State<ScrabbleGame> createState() => _ScrabbleGameState();
}

class _ScrabbleGameState extends State<ScrabbleGame> {
  // Create a key to access the ScrabbleWordInputWidget
  final GlobalKey<ScrabbleWordInputWidgetState> wordInputKey =
      GlobalKey<ScrabbleWordInputWidgetState>();

  @override
  Widget build(BuildContext context) {
    // Get players from arguments if not provided directly
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final gamePlayers = widget.players ?? args?['players'] as List<Player>?;

    return BlocProvider(
      create: (context) {
        final bloc = ScrabbleBloc();

        if (gamePlayers != null && gamePlayers.isNotEmpty) {
          // Initialize with provided players
          bloc.add(InitializeScrabbleGame(players: gamePlayers));
        } else {
          // Load from saved game
          bloc.add(LoadSavedGame());
        }

        return bloc;
      },
      child: BlocConsumer<ScrabbleBloc, ScrabbleState>(
        listener: (context, state) {
          if (state is ScrabbleGameState) {
            // Обновляем виджет ввода слова при изменении хода
            if (wordInputKey.currentState != null) {
              final wordInputState = wordInputKey.currentState!;
              wordInputState.updateFromState(
                  state.currentPlayerIndex, state.moveHistory);
            }
          }
        },
        builder: (context, state) {
          if (state is! ScrabbleGameState) {
            final theme = UIThemes.of(context);
            return Scaffold(
              backgroundColor: theme.bgColor,
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          final gameState = state;

          return PopScope(
            canPop: false,
            child: Scaffold(
              appBar: CustomAppBar(
                leftButtonText: S.of(context).menu,
                onLeftButtonPressed: () =>
                    Navigator.pushNamed(context, '/home'),
                isRules: true,
                rightButtonText: S.of(context).rules,
                onRightButtonPressed: () =>
                    Navigator.pushNamed(context, '/scrabbleRules'),
              ),
              body: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ScrabbleWordInputWidget(
                  key: wordInputKey,
                  players: gameState.players,
                  currentPlayerIndex: gameState.currentPlayerIndex,
                  moveHistory: gameState.moveHistory,
                  onSubmitWord: (player, word, score, modifiers) {
                    context.read<ScrabbleBloc>().add(SubmitWord(
                          player: player,
                          word: word,
                          score: score,
                          modifiers: modifiers,
                        ));
                  },
                  onSkipTurn: (player) {
                    context.read<ScrabbleBloc>().add(SkipTurn(player: player));
                  },
                ),
              ),
              bottomNavigationBar: BottomGameBar(
                dialogWidget: const InfoscrabbleDialog(),
                isArrow: true,
                rightButtonText: S.of(context).options,
                onRightBtnTap: () {
                  // Show game completion dialog
                  _showGameEndModal(context, gameState.players);
                },
              ),
            ),
          );
        },
      ),
    );
  }

  void _showGameEndModal(BuildContext context, List<Player> players) {
    if (players.isEmpty) return;

    // Calculate scores for each player based on move history
    final moveHistory = wordInputKey.currentState?.moveHistory;
    if (moveHistory != null && moveHistory.isNotEmpty) {
      // Reset all player scores first
      for (var player in players) {
        player.score = 0;
      }

      // Calculate total score for each player
      for (var move in moveHistory) {
        final player = move['player'] as Player;
        final score = move['score'] as int;

        // Find the player in the players list and update their score
        final playerIndex = players.indexWhere((p) => p.id == player.id);
        if (playerIndex != -1) {
          players[playerIndex].score += score;
        }
      }
    }

    // Save the game when opening options modal (in case user exits to menu)
    context.read<ScrabbleBloc>().add(SaveGameSession());

    // Determine if it's a single player game
    final bool isSinglePlayer = players.length == 1;

    GameEndModalHelper.showCommonCounterStyleModal(
      context: context,
      players: players,
      isSinglePlayer: isSinglePlayer,
      maxPlayers: GameMaxPlayers.scrabble,
      onContinue: () {},
      onNewRound: () {
        // Reset the game with the same players
        context.read<ScrabbleBloc>().add(ResetGame(keepPlayers: true));
        // Reset the word input widget
        wordInputKey.currentState?.resetGame();
      },
      onNewGame: () {
        // Delete the saved game before starting a new one
        context.read<ScrabbleBloc>().add(DeleteSavedGame());
        context.read<ScrabbleBloc>().add(ResetGame(keepPlayers: false));
        // Helper already closed the modal, just navigate
        Navigator.pushNamed(context, '/scrabbleStartGame');
      },
      onReturnToMenu: () {
        Navigator.pushNamed(context, '/home');
      },
      onAddPlayerToBloc: (newPlayer) {
        context.read<ScrabbleBloc>().add(AddPlayer(newPlayer));
      },
      onReopenModal: (ctx, updatedPlayers) {
        _showGameEndModal(ctx, updatedPlayers);
      },
    );
  }
}
