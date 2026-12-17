import 'package:board_buddy/config/constants/app_constants.dart';
import 'package:board_buddy/config/theme/app_theme.dart';
import 'package:board_buddy/features/games/common/utils/game_end_modal_helper.dart';
import 'package:board_buddy/features/games/uno/bloc/uno_bloc.dart';
import 'package:board_buddy/features/games/uno/widgets/info_uno_dialog_widget.dart';
import 'package:board_buddy/l10n/l10n.dart';
import 'package:board_buddy/shared/models/player_model.dart';
import 'package:board_buddy/shared/widgets/game_widgets/player_card.dart';
import 'package:board_buddy/shared/widgets/game_widgets/players_indicator.dart';
import 'package:board_buddy/shared/widgets/game_widgets/points_keyboard.dart';
import 'package:board_buddy/shared/widgets/ui/bottom_game_widget.dart';
import 'package:board_buddy/shared/widgets/ui/custom_app_bar.dart';
import 'package:board_buddy/shared/widgets/ui/modal_window_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not_static_icons/not_static_icons.dart';

/// uno game screen
class UnoGame extends StatefulWidget {
  final List<Player> players;
  final int scoreLimit;
  final String gameMode;

  const UnoGame({
    super.key,
    required this.players,
    required this.scoreLimit,
    required this.gameMode,
  });

  @override
  State<UnoGame> createState() => _UnoGameState();
}

class _UnoGameState extends State<UnoGame> with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _animationController;
  late final Animation<double> _animation;

  // Icon controllers for keyboard buttons
  final _repeatIconController = AnimatedIconController();
  final _banIconController = AnimatedIconController();
  final _grid2x2IconController = AnimatedIconController();
  final _gridPlus4IconController = AnimatedIconController();
  final _replaceIconController = AnimatedIconController();

  // Local state to track current page
  int _currentPageIndex = 0;
  bool _isInitialized = false;
  bool _isGameEndModalShown = false;

  @override
  void initState() {
    super.initState();

    // Initialize PageController with initial page 0
    _pageController = PageController(
      initialPage: 0,
      viewportFraction: 0.85,
    );

    // Initialize animation controller
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutQuad,
    );

    // Initialize the game in the BLoC
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_isInitialized) {
        final bloc = context.read<UnoBloc>();

        // Check if this is a new game
        if (widget.players.isEmpty) {
          bloc.add(LoadSavedGame());
        } else {
          bloc.add(InitializeUnoGame(
            players: widget.players,
            scoreLimit: widget.scoreLimit,
            gameMode: widget.gameMode,
          ));
        }

        _isInitialized = true;
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _updateScore(int scoreChange) {
    final bloc = context.read<UnoBloc>();
    bloc.updateScore(scoreChange);
    _animationController.reset();
    _animationController.forward().then((_) {
      bloc.resetScoreAnimation();
    });
  }

  void _showGameEndModal(
      List<Player> players, String gameMode, int scoreLimit) {
    // Check if modal is already shown
    if (_isGameEndModalShown) return;

    // Set flag that modal is shown
    _isGameEndModalShown = true;

    final bloc = context.read<UnoBloc>();
    // Mark that the game end modal has been shown
    bloc.markGameEndModalShown();

    // Save the game when opening options modal (in case user exits to menu)
    bloc.add(SaveGameSession());

    GameEndModalHelper.showUnoStyleModal(
      context: context,
      players: players,
      gameMode: gameMode,
      scoreLimit: scoreLimit,
      maxPlayers: GameMaxPlayers.uno,
      onContinueGame: () {
        bloc.continueGame();
        _isGameEndModalShown = false;
      },
      onNewGameWithSamePlayers: () {
        bloc.startNewGameWithSamePlayers();
        _isGameEndModalShown = false;
      },
      onNewGame: () {
        // Delete the saved game before starting a new one
        bloc.add(DeleteSavedGame());
        bloc.startNewGame();
        _isGameEndModalShown = false;
      },
      onReturnToMenu: () {
        // Game is already saved, just reset the flag
        // Navigation is handled by GameEndModalHelper
        _isGameEndModalShown = false;
      },
      onAddPlayerToBloc: (newPlayer) {
        bloc.add(AddPlayer(newPlayer));
      },
      onReopenModal: (updatedPlayers, updatedGameMode, updatedScoreLimit) {
        final current = bloc.state;
        if (current is UnoGameState) {
          _isGameEndModalShown = false;
          _showGameEndModal(
              current.players, current.gameMode, current.scoreLimit);
        }
      },
    );
  }

  void _showEndGameModalWithoutScoreLimit() {
    final bloc = context.read<UnoBloc>();
    final currentState = bloc.state;

    if (currentState is UnoGameState) {
      // Show the same game end modal as when score limit is reached
      _showGameEndModal(
          currentState.players, currentState.gameMode, currentState.scoreLimit);
    } else {
      // Fallback to simple modal if state is not available
      ModalWindowWidget.show(
        context,
        mainText: S.of(context).youHaveAnUnfinishedGame,
        button1Text: S.of(context).doReturn,
        button2Text: S.of(context).options,
        button1Action: () => Navigator.pop(context),
        button2Action: () {
          bloc.returnToMenu();
          Navigator.pushNamed(context, '/home');
        },
      );
    }
  }

  void _undo() {
    final bloc = context.read<UnoBloc>();
    bloc.undo();
    _animationController.reset();
    _animationController.forward().then((_) {
      bloc.resetScoreAnimation();
    });
  }

  void _redo() {
    final bloc = context.read<UnoBloc>();
    bloc.redo();
    _animationController.reset();
    _animationController.forward().then((_) {
      bloc.resetScoreAnimation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = UIThemes.of(context);
    final bloc = context.read<UnoBloc>();

    return BlocConsumer<UnoBloc, UnoState>(
      listenWhen: (previous, current) {
        // Listen only to UnoGameState changes
        if (current is UnoGameState && previous is UnoGameState) {
          // If previous state already had gameEnded = true, don't trigger listener
          if (previous.gameEnded && current.gameEnded) {
            return false;
          }
        }
        return current is UnoGameState;
      },
      listener: (context, state) {
        if (state is UnoGameState) {
          // If current player index in BLoC differs from current page,
          // and this is not caused by our own page change,
          // then navigate to the needed page
          if (state.currentPlayerIndex != _currentPageIndex) {
            _pageController.animateToPage(
              state.currentPlayerIndex,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }

          // Show game end modal if game ended and modal hasn't been shown yet
          if (state.gameEnded &&
              !state.hasShownGameEndModal &&
              !_isGameEndModalShown) {
            _showGameEndModal(state.players, state.gameMode, state.scoreLimit);
          }
        }
      },
      builder: (context, state) {
        if (state is! UnoGameState) {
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
              onLeftButtonPressed: () => Navigator.pushNamed(context, '/home'),
              isRules: true,
              rightButtonText: S.of(context).rules,
              onRightButtonPressed: () =>
                  Navigator.pushNamed(context, '/unoRules'),
            ),
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: GeneralConst.paddingHorizontal),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${S.of(context).gameUpTo}${gameState.scoreLimit}',
                              style: theme.display2
                                  .copyWith(color: theme.secondaryTextColor),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: constraints.maxHeight * 0.4,
                        child: Column(
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  PageView.builder(
                                    controller: _pageController,
                                    itemCount: gameState.players.length,
                                    pageSnapping: true,
                                    padEnds: true,
                                    onPageChanged: (index) {
                                      // Update local state
                                      _currentPageIndex = index;
                                      // Update state in BLoC
                                      bloc.add(ChangeCurrentPlayer(index));
                                    },
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal:
                                              GeneralConst.paddingHorizontal /
                                                  2,
                                        ),
                                        child: PlayerCard(
                                          player: gameState.players[index],
                                        ),
                                      );
                                    },
                                  ),

                                  // animation for score
                                  if (gameState.isScoreChanging)
                                    AnimatedBuilder(
                                      animation: _animation,
                                      builder: (context, child) {
                                        return Positioned(
                                          top: 60 - (_animation.value * 40),
                                          left: 0,
                                          right: 0,
                                          child: Opacity(
                                            opacity: 1.0 - _animation.value,
                                            child: Center(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 6,
                                                ),
                                                child: Text(
                                                  gameState.lastScoreChange > 0
                                                      ? '+${gameState.lastScoreChange}'
                                                      : '${gameState.lastScoreChange}',
                                                  style:
                                                      theme.display2.copyWith(
                                                    color: theme
                                                        .secondaryTextColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: gameState.players
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final index = entry.key;
                                final player = entry.value;
                                final firstLetter =
                                    player.name.characters.first;
                                return GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    _pageController.animateToPage(
                                      index,
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0),
                                    child: PlayerIndicator(
                                      letter: firstLetter,
                                      isActive:
                                          index == gameState.currentPlayerIndex,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                      const Spacer(),

                      // points keyboard
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: GeneralConst.paddingHorizontal),
                        child: CustomKeyboard(
                          buttons: [
                            [
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.one,
                                onPressed: () => _updateScore(1),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.two,
                                onPressed: () => _updateScore(2),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.three,
                                onPressed: () => _updateScore(3),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.four,
                                onPressed: () => _updateScore(4),
                              ),
                            ],
                            [
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.five,
                                onPressed: () => _updateScore(5),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.six,
                                onPressed: () => _updateScore(6),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.seven,
                                onPressed: () => _updateScore(7),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.eight,
                                onPressed: () => _updateScore(8),
                              ),
                            ],
                            [
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.nine,
                                onPressed: () => _updateScore(9),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.zero,
                                onPressed: () => _updateScore(0),
                              ),
                              KeyboardButton(
                                buttonText: UnoLikeGameCardsText.plusTwo,
                                onPressed: () => _updateScore(20),
                              ),
                              KeyboardButton(
                                icon: RepeatIcon(
                                  color: theme.textColor,
                                  hoverColor: theme.secondaryTextColor,
                                  strokeWidth: 1,
                                  size: 30,
                                  interactive: false,
                                  controller: _repeatIconController,
                                ),
                                onPressed: () => _updateScore(20),
                                iconController: _repeatIconController,
                              ),
                            ],
                            [
                              KeyboardButton(
                                icon: BanIcon(
                                  animationDuration:
                                      Duration(milliseconds: 450),
                                  color: theme.textColor,
                                  hoverColor: theme.secondaryTextColor,
                                  strokeWidth: 1,
                                  size: 30,
                                  interactive: false,
                                  controller: _banIconController,
                                ),
                                onPressed: () => _updateScore(20),
                                iconController: _banIconController,
                              ),
                              KeyboardButton(
                                icon: Grid2x2Icon(
                                  color: theme.textColor,
                                  hoverColor: theme.secondaryTextColor,
                                  strokeWidth: 1,
                                  size: 30,
                                  interactive: false,
                                  controller: _grid2x2IconController,
                                ),
                                onPressed: () => _updateScore(50),
                                iconController: _grid2x2IconController,
                              ),
                              KeyboardButton(
                                icon: GridPlus4Icon(
                                  color: theme.textColor,
                                  hoverColor: theme.secondaryTextColor,
                                  strokeWidth: 1,
                                  size: 30,
                                  interactive: false,
                                  controller: _gridPlus4IconController,
                                ),
                                onPressed: () => _updateScore(50),
                                iconController: _gridPlus4IconController,
                              ),
                              KeyboardButton(
                                icon: ReplaceIcon(
                                  color: theme.textColor,
                                  hoverColor: theme.secondaryTextColor,
                                  strokeWidth: 1,
                                  size: 30,
                                  interactive: false,
                                  controller: _replaceIconController,
                                ),
                                onPressed: () => _updateScore(40),
                                iconController: _replaceIconController,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  );
                },
              ),
            ),
            bottomNavigationBar: BottomGameBar(
              dialogWidget: const InfoUnoDialog(),
              isArrow: true,
              rightButtonText: S.of(context).options,
              onLeftArrowTap: _undo,
              onRightArrowTap: _redo,
              onRightBtnTap: _showEndGameModalWithoutScoreLimit,
              isLeftArrowActive: bloc.canUndo(),
              isRightArrowActive: bloc.canRedo(),
            ),
          ),
        );
      },
    );
  }
}
