// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class SKo extends S {
  SKo([String locale = 'ko']) : super(locale);

  @override
  String get boardBuddy => '보드 버디';

  @override
  String get about => '소개';

  @override
  String get games => '게임';

  @override
  String get rules => '규칙';

  @override
  String get settings => '설정';

  @override
  String get back => '뒤로';

  @override
  String get checkMyWebsite => '웹사이트 방문하기';

  @override
  String get followMeOnXTwitter => 'x (twitter)에서 팔로우하기';

  @override
  String get githubRepository => 'github 저장소';

  @override
  String get sinceThisIsAnOpenSourceProjectYouCanLeave =>
      '오픈소스 프로젝트이므로 자유롭게 기여해 주세요';

  @override
  String get projectWebsite => '프로젝트 웹사이트';

  @override
  String get rateTheApp => '앱 평가하기';

  @override
  String get shareWithFriends => '친구와 공유하기';

  @override
  String get letsYouTrackScoresAndKeyMomentsEffortlesslyKeepingYour =>
      ' 점수와 주요 순간을 손쉽게 기록하여 게임에 집중할 수 있습니다';

  @override
  String get heyMyNameIsGleb => '안녕하세요! 저는 글렙입니다';

  @override
  String get emailCopied => '이메일이 복사되었습니다';

  @override
  String get languages => '언어';

  @override
  String get reportABug => '버그 신고하기';

  @override
  String get shareFeedback => '피드백 공유하기';

  @override
  String get featureRequest => '기능 요청';

  @override
  String get others => '기타';

  @override
  String get english => '영어';

  @override
  String get russian => '러시아어';

  @override
  String get uno => 'uno';

  @override
  String get scrabble => '스크래블';

  @override
  String get unoFlip => 'uno flip';

  @override
  String get dos => 'dos';

  @override
  String get set => 'set';

  @override
  String get munchkin => '먼치킨';

  @override
  String get common => '카운터';

  @override
  String get gameGoal => '게임 목표:';

  @override
  String get preparation => '준비:';

  @override
  String get munchkinGameObjectiveDescription =>
      '몬스터를 물리치고 장비, 저주, 능력 카드를 사용하여 가장 먼저 레벨 10에 도달하세요.';

  @override
  String get munchkinShuffleCardsInstruction =>
      '문 카드와 보물 카드를 섞어 두 개의 별도 덱으로 나누세요.';

  @override
  String get munchkinInitialCardsInstruction =>
      '각 플레이어는 문 덱에서 4장, 보물 덱에서 4장을 가져갑니다.';

  @override
  String get munchkinStartingGearInstruction =>
      '플레이어는 시작 장비 카드가 있으면 테이블 위에 놓습니다.';

  @override
  String get gameTurnTitle => '게임 턴:';

  @override
  String get munchkinTurnDescription => '플레이어가 문 덱의 맨 위 카드를 뽑습니다. 가능한 결과:';

  @override
  String get munchkinMonsterEncounter => '몬스터: 전투합니다 (\'전투\' 참조).';

  @override
  String get munchkinCurseEncounter => '저주: 즉시 자신에게 적용합니다.';

  @override
  String get munchkinOtherCardEncounter => '기타 카드: 손에 보관합니다.';

  @override
  String get munchkinNoMonsterActionsTitle => '몬스터가 없을 경우, 플레이어는:';

  @override
  String get munchkinNoMonsterActionsDescription =>
      '손에 있는 몬스터를 꺼내 싸우거나(선택) \'말썽 찾기\'를 합니다(문 덱에서 카드를 손으로 뽑기).';

  @override
  String get munchkinCombatTitle => '전투 (몬스터가 있을 경우):';

  @override
  String get munchkinCombatCompareLevels => '캐릭터의 레벨(보너스 포함)과 몬스터의 레벨을 비교합니다.';

  @override
  String get munchkinCombatWinCondition => '레벨이 같거나 높으면 승리하여 보물과 레벨을 획득합니다.';

  @override
  String get munchkinCombatHelpOrBoost =>
      '레벨이 낮으면: 다른 플레이어에게 도움을 요청하거나(협상) 손에 있는 카드로 자신을 강화할 수 있습니다.';

  @override
  String get munchkinCombatEscapeRules =>
      '이길 수 없으면 도주합니다(주사위 굴리기). 5 또는 6이 나오면 성공. 도주 실패 시 몬스터 카드에 적힌 결과를 따릅니다.';

  @override
  String get munchkinEndTurnDiscardRules =>
      '턴 종료 시 카드가 5장 이상이면 초과분을 버립니다. 가장 낮은 레벨의 플레이어에게 줍니다.';

  @override
  String get cardTypesTitle => '카드 종류:';

  @override
  String get munchkinMonstersCardType => '몬스터 — 싸워서 레벨업합니다.';

  @override
  String get munchkinEquipmentCardType => '장비 — 전투 시 레벨에 보너스를 줍니다.';

  @override
  String get munchkinCursesCardType => '저주 — 캐릭터나 다른 플레이어를 방해합니다.';

  @override
  String get munchkinMonsterEnhancersCardType => '몬스터 강화 — 몬스터의 전투력을 올립니다.';

  @override
  String get munchkinOneTimeItemsCardType => '일회용 아이템 — 전투 중 또는 기타 효과에 사용합니다.';

  @override
  String get specialRulesTitle => '특별 규칙:';

  @override
  String get munchkinMonsterVictoryReward => '몬스터 처치: 몬스터를 물리치면 레벨과 보물을 얻습니다.';

  @override
  String get munchkinLevel10Condition => '레벨 10: 마지막 레벨은 반드시 몬스터를 물리쳐야 달성됩니다.';

  @override
  String get munchkinDeathRules => '사망: 레벨과 종족(또는 직업)을 제외한 모든 카드를 잃습니다.';

  @override
  String get victoryTitle => '승리:';

  @override
  String get munchkinVictoryCondition => '가장 먼저 레벨 10에 도달한 플레이어가 승리합니다!';

  @override
  String get munchkinTrademarkNotice =>
      'munchkin®은 steve jackson games의 등록 상표입니다.';

  @override
  String get setGameObjectiveDescription =>
      '각 속성이 모든 카드에서 같거나 모두 다른 세트(3장의 카드 그룹)를 찾으세요.';

  @override
  String get setCardAttributesTitle => '카드 속성:';

  @override
  String get setCardAttributesDescription => '각 카드는 고유하며 4가지 속성을 가집니다:';

  @override
  String get setCardAttributeNumberOfSymbols => '기호 수: 1, 2, 또는 3.';

  @override
  String get setCardAttributeSymbolType => '기호 유형: 타원, 다이아몬드, 물결.';

  @override
  String get setCardAttributeSymbolColor => '기호 색상: 빨강, 초록, 보라.';

  @override
  String get setCardAttributeFillType => '채우기 유형: 비어있음, 줄무늬, 채워짐.';

  @override
  String get setGameTurnStepDealerSetup => '딜러가 12장의 카드를 놓습니다.';

  @override
  String get setGameTurnStepFindingSet =>
      '플레이어들이 동시에 세트를 찾습니다. 먼저 찾은 사람이 외칩니다: \'세트!\'';

  @override
  String get setGameTurnStepValidation =>
      '정확성 확인: 맞으면 플레이어가 카드를 가져가고 딜러가 새 카드 3장으로 교체합니다. 틀리면 1점을 잃거나 턴을 건너뜁니다(합의에 따라).';

  @override
  String get setGameTurnStepContinue => '올바른 세트 예시:';

  @override
  String get setExampleOfValidSetColor => '속성 \'색상\': 모두 다름 (빨강, 초록, 보라).';

  @override
  String get setExampleOfValidSetNumber => '속성 \'수\': 모두 같음 (2개).';

  @override
  String get setExampleOfValidSetType => '속성 \'유형\': 모두 다름 (타원, 다이아몬드, 물결).';

  @override
  String get setExampleOfValidSetFill => '속성 \'채우기\': 모두 같음 (줄무늬).';

  @override
  String get setNoSetFoundTitle => '세트를 찾을 수 없을 때:';

  @override
  String get setNoSetFoundDescription =>
      '12장 중 세트가 없으면 딜러가 3장을 추가합니다(최대 21장). 21장 중에는 항상 세트가 존재합니다.';

  @override
  String get setScoringTitle => '점수:';

  @override
  String get setScoringPointPerSet => '찾은 세트당 1점.';

  @override
  String get setScoringGameEnd => '덱이 소진되거나 미리 정한 점수에 도달하면 게임이 종료됩니다.';

  @override
  String get setImportantRulesTitle => '중요 규칙:';

  @override
  String get setImportantRuleConfirmation =>
      '이전 세트가 확인되기 전에는 새 세트를 선언할 수 없습니다.';

  @override
  String get setImportantRuleCardPosition => '세트를 이루는 카드는 어떤 순서로든 배열할 수 있습니다.';

  @override
  String get setImportantRuleSimplifiedMode =>
      '학습용으로 3가지 속성만 사용하여 게임을 단순화할 수 있습니다.';

  @override
  String get setTrademarkNotice => 'set®은 set enterprises, inc.의 등록 상표입니다.';

  @override
  String get scrabbleGameSetTitle => '게임 구성:';

  @override
  String get scrabbleGameObjectiveDescription =>
      '보드에 십자말풀이 형태로 단어를 만드세요. 상대보다 더 많은 점수를 획득하세요.';

  @override
  String get scrabbleGameSetBoard => '15x15 보드.';

  @override
  String get scrabbleGameSetLetters => '104개 타일 (빈 타일 2개 포함).';

  @override
  String get scrabbleGameSetAccessories => '거치대 4개, 타일 주머니.';

  @override
  String get scrabblePreparationShuffle => '주머니 안의 타일을 섞으세요.';

  @override
  String get scrabblePreparationDrawTiles => '각 플레이어가 7개의 타일을 뽑습니다.';

  @override
  String get scrabblePreparationFirstTurnRule =>
      '무작위로 뽑은 타일이 알파벳 순서에서 가장 앞선 플레이어가 먼저 시작합니다.';

  @override
  String get scrabbleTurnRulesTitle => '턴 규칙:';

  @override
  String get scrabbleTurnRuleFirstWord => '첫 번째 단어: 반드시 중앙 칸(별)을 통과해야 합니다.';

  @override
  String get scrabbleTurnRuleWordDirection => '모든 단어는 가로 또는 세로로 배치해야 합니다.';

  @override
  String get scrabbleTurnRuleLetterPlacement =>
      '새 타일은 반드시 새 단어 또는 기존 단어의 일부를 이루어야 합니다.';

  @override
  String get scrabbleScoringTitle => '점수 계산:';

  @override
  String get scrabbleScoringWordPoints => '단어 점수: 타일 점수의 합 + 보드 칸 보너스.';

  @override
  String get scrabbleScoringBlueBonus => '파란 칸은 글자 점수를 2배/3배로 합니다.';

  @override
  String get scrabbleScoringRedBonus => '빨간 칸은 단어 점수를 2배/3배로 합니다.';

  @override
  String get scrabbleFeaturesTitle => '특징:';

  @override
  String get scrabbleFeatureBlankTile => '빈 타일은 어떤 글자든 대신할 수 있지만 점수는 없습니다.';

  @override
  String get scrabbleFeatureSevenTileBonus =>
      '한 턴에 7개 타일을 모두 사용하면 50점 보너스를 받습니다.';

  @override
  String get scrabbleFeatureRefillTiles => '매 턴 후 거치대에 7개가 되도록 타일을 보충합니다.';

  @override
  String get endGameTitle => '게임 종료:';

  @override
  String get scrabbleEndGameNoTiles => '타일이 없고 더 이상 놓을 수 없을 때 게임이 종료됩니다.';

  @override
  String get scrabbleEndGameSkippedTurns => '모든 플레이어가 두 번 연속 턴을 넘기면 게임이 종료됩니다.';

  @override
  String get scrabbleEndGameRemainingTilesPenalty =>
      '사용하지 않은 타일은 플레이어의 점수에서 차감됩니다.';

  @override
  String get scrabbleAdditionalPointsTitle => '추가 규칙:';

  @override
  String get scrabbleAdditionalReplaceTiles => '플레이어는 타일을 교환하고 턴을 넘길 수 있습니다.';

  @override
  String get scrabbleAdditionalDisputedWords => '이의가 제기된 단어는 합의된 사전에서 확인합니다.';

  @override
  String get scrabbleAdditionalWordRules => '모든 단어는 완전하고 언어 규칙을 따라야 합니다.';

  @override
  String get scrabbleTrademarkNotice => 'scrabble®은 hasbro, inc.의 등록 상표입니다.';

  @override
  String get unoGameObjectiveDescription =>
      '가장 먼저 모든 카드를 내고 상대의 남은 카드에서 점수를 얻으세요. 먼저 500점에 도달한 플레이어가 승리합니다.';

  @override
  String get unoPreparationDistributeCards => '각 플레이어에게 7장씩 나눠줍니다.';

  @override
  String get unoPreparationDeckInCenter => '남은 덱을 중앙에 뽑는 더미로 놓습니다.';

  @override
  String get unoPreparationFlipFirstCard => '맨 위 카드를 뒤집어 버리는 더미를 시작합니다.';

  @override
  String get unoGameTurnTitle => '플레이어는 색상, 숫자 또는 기호가 일치하는 카드를 차례로 냅니다.';

  @override
  String get unoTurnRuleMatchCard => '플레이어는 색상, 숫자 또는 기호가 일치하는 카드를 차례로 냅니다.';

  @override
  String get unoTurnRuleDrawCard =>
      '낼 수 없으면 카드를 한 장 뽑습니다. 낼 수 있으면 바로 낼 수 있습니다.';

  @override
  String get unoTurnRuleOptionalDraw =>
      '낼 수 있는 카드가 있어도 뽑을 수 있지만, 같은 턴에는 낼 수 없습니다.';

  @override
  String get unoActiveCardsTitle => '액션 카드:';

  @override
  String get unoActiveCardSkipTurn => '\'건너뛰기\': 다음 플레이어가 턴을 잃습니다.';

  @override
  String get unoActiveCardDrawTwo => '\'2장 뽑기\': 다음 플레이어가 2장을 뽑고 턴을 잃습니다.';

  @override
  String get unoActiveCardReverse => '\'리버스\': 진행 방향이 바뀝니다.';

  @override
  String get unoActiveCardWild => '\'와일드\': 색상을 선택할 수 있습니다.';

  @override
  String get unoActiveCardWildDrawFour =>
      '\'와일드 4장 뽑기\': 색상을 선택하고 다음 플레이어가 4장을 뽑습니다. 일치하는 카드가 없을 때만 사용 가능합니다.';

  @override
  String get specialCardsTitle => '특수 카드:';

  @override
  String get unoSpecialCardSwap => '\'핸드 교환\': 아무 플레이어와 손패를 교환하고 색상을 선택합니다.';

  @override
  String get unoSpecialCardBlank => '\'빈 카드\': 게임 시작 전에 규칙을 정하세요.';

  @override
  String get unoSpecialRuleUnoCall =>
      '\'우노\'를 외치는 것을 잊으셨나요? 다음 플레이어의 턴 전에 들키면 2장을 뽑습니다.';

  @override
  String get unoSpecialRuleReshuffle => '뽑는 더미가 비면 버리는 더미를 다시 섞습니다.';

  @override
  String get unoScoringTitle => '점수:';

  @override
  String get unoScoringNumberCards => '숫자 카드: 표시된 숫자.';

  @override
  String get unoScoring20PointsCards => '\'건너뛰기\', \'2장 뽑기\', \'리버스\': 20점.';

  @override
  String get unoScoring50PointsCards => '\'와일드\', \'와일드 4장 뽑기\': 50점.';

  @override
  String get unoScoring40PointsCards => '\'핸드 교환\', \'빈 카드\': 40점.';

  @override
  String get unoVictory500Points => '먼저 500점에 도달한 플레이어가 승리합니다.';

  @override
  String get unoVictoryLowestScoreAlternative =>
      '대안: 게임 종료 후 가장 낮은 점수의 플레이어가 승리합니다.';

  @override
  String get unoTrademarkNotice => 'uno®는 mattel의 등록 상표입니다.';

  @override
  String get unoFlipGameObjectiveDescription =>
      '모든 카드를 내고 상대의 남은 카드에서 점수를 얻으세요. 먼저 500점에 도달한 플레이어가 승리합니다.';

  @override
  String get unoFlipGameStartTitle => '게임 시작:';

  @override
  String get unoFlipGameStartDealCards => '각 플레이어가 7장을 받습니다.';

  @override
  String get unoFlipGameStartLightSide => '덱의 밝은 면에서 게임을 시작합니다.';

  @override
  String get unoFlipTurnRuleMatchCard => '색상, 숫자 또는 기호가 일치하는 카드를 냅니다.';

  @override
  String get unoFlipTurnRuleDrawCard => '일치하는 카드가 없으면 더미에서 뽑습니다.';

  @override
  String get unoFlipTurnRuleFlipCard => '\'뒤집기\' 카드는 게임을 덱의 반대편으로 전환합니다.';

  @override
  String get unoFlipLightSideCardsTitle => '밝은 면:';

  @override
  String get unoFlipLightSideDrawOne => '\'1장 뽑기\'';

  @override
  String get unoFlipLightSideReverse => '\'리버스\'';

  @override
  String get unoFlipLightSideSkipTurn => '\'턴 건너뛰기\'';

  @override
  String get unoFlipLightSideWildCard => '\'와일드\'';

  @override
  String get unoFlipLightSideWildDrawTwo => '\'와일드 2장 뽑기\'';

  @override
  String get unoFlipDarkSideCardsTitle => '어두운 면:';

  @override
  String get unoFlipDarkSideDrawFive => '\'5장 뽑기\'';

  @override
  String get unoFlipDarkSideReverse => '\'리버스\'';

  @override
  String get unoFlipDarkSideSkipAll => '\'전원 건너뛰기\'';

  @override
  String get unoFlipDarkSideWildCard => '\'와일드\'';

  @override
  String get unoFlipDarkSideDrawUntilColor => '\'일치하는 색이 나올 때까지 뽑기\'';

  @override
  String get unoFlipKeyMomentFlipCardEffect =>
      '\'뒤집기\' 카드 후 게임 전체가 반대편으로 전환됩니다.';

  @override
  String get unoFlipKeyMoment => '주요 순간:';

  @override
  String get unoFlipKeyMomentUnoCall =>
      '끝에서 두 번째 카드를 낼 때 \'우노!\'를 외치세요. 잊고 들키면 2장을 뽑습니다.';

  @override
  String get unoFlipScoringTitle => '점수:';

  @override
  String get unoFlipScoringRoundWinnerPoints => '라운드 승자는 상대의 남은 카드에서 점수를 얻습니다:';

  @override
  String get unoFlipScoringNumberCards => '숫자 카드: 표시된 숫자.';

  @override
  String get unoFlipScoringActiveCards => '액션 카드: 종류에 따라 20~60점.';

  @override
  String get unoFlipVictory500Points => '먼저 500점에 도달한 플레이어가 승리합니다.';

  @override
  String get unoFlipVictoryLowestScoreAlternative =>
      '대안: 게임 종료 후 가장 낮은 점수의 플레이어가 승리합니다.';

  @override
  String get unoFlipTrademarkNotice => 'uno flip®는 mattel의 등록 상표입니다.';

  @override
  String get dosGameObjectiveTitle => '목표:';

  @override
  String get dosGameObjectiveDescription =>
      '모든 카드를 내고 상대의 남은 카드에서 점수를 얻으세요. 먼저 200점에 도달한 플레이어가 승리합니다.';

  @override
  String get dosPreparationDealCards => '각 플레이어에게 7장씩 나눠줍니다.';

  @override
  String get dosPreparationCentralRow => '\'중앙 줄\'에 2장의 카드를 놓습니다';

  @override
  String get dosPreparationDrawPile => '나머지 덱을 옆에 뽑는 더미로 놓습니다.';

  @override
  String get dosTurnRulePickCards => '플레이어는 차례로 손패의 카드를 중앙 줄의 카드와 맞춥니다:';

  @override
  String get dosTurnRuleSingleMatch => '단일 매치: 숫자가 일치하는 카드.';

  @override
  String get dosTurnRuleDoubleMatch => '더블 매치: 두 카드의 합이 중앙 줄 카드의 숫자와 같음.';

  @override
  String get dosTurnRuleDrawCard => '매치가 불가능하면 카드를 한 장 뽑습니다. 맞으면 바로 낼 수 있습니다.';

  @override
  String get dosTurnRuleEndTurn => '턴 종료 시 중앙 줄을 2장으로 보충합니다.';

  @override
  String get dosBonusNumberColorMatchAddCard => '보너스:';

  @override
  String get dosBonus => '보너스:';

  @override
  String get dosBonusDoubleColorMatchDrawCard =>
      '더블 색상 매치: 다른 모든 플레이어가 1장을 뽑습니다.';

  @override
  String get dosSpecialCardWildDos => '\'와일드 도스\': 어떤 색상의 두 카드를 대체합니다.';

  @override
  String get dosSpecialCardWildNumber =>
      '\'와일드 #\': 해당 색상의 아무 숫자(1~10)를 대체합니다.';

  @override
  String get dosSpecialRuleDosCall =>
      '카드가 2장 남으면 \'도스!\'를 외치세요. 잊고 들키면 2장을 뽑습니다.';

  @override
  String get dosSpecialRule => '특별 규칙:';

  @override
  String get dosScoringNumberCards => '숫자 카드: 표시된 숫자.';

  @override
  String get dosScoring => '점수:';

  @override
  String get dosScoringWildDos => '\'와일드 도스\': 20점.';

  @override
  String get dosScoringWildNumber => '\'와일드 #\': 40점.';

  @override
  String get dosVictory200Points => '먼저 200점에 도달한 플레이어가 승리합니다.';

  @override
  String get dosTrademarkNotice => 'dos®는 mattel의 등록 상표입니다.';

  @override
  String get setGameTurnStepFour => '게임이 계속됩니다.';

  @override
  String get theme => '테마';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get results => '결과';

  @override
  String get close => '닫기';

  @override
  String get players => '플레이어';

  @override
  String get total => '합계';

  @override
  String get name => '이름';

  @override
  String get round => '라운드';

  @override
  String get gear => '장비';

  @override
  String get level => '레벨';

  @override
  String get totalStrength => '총 전투력: ';

  @override
  String get modifiers => '수정치';

  @override
  String get addPlayer => '플레이어 추가';

  @override
  String get race1 => '종족 1';

  @override
  String get dwarf => '드워프';

  @override
  String get elf => '엘프';

  @override
  String get halfling => '하플링';

  @override
  String get halfBreed => '혼혈';

  @override
  String get human => '인간';

  @override
  String get secondRace => '종족 2';

  @override
  String get class1 => '직업 1';

  @override
  String get cleric => '성직자';

  @override
  String get thief => '도적';

  @override
  String get warrior => '전사';

  @override
  String get wizard => '마법사';

  @override
  String get superMunch => '슈퍼 먼치';

  @override
  String get noClass => '직업 없음';

  @override
  String get class2 => '직업 2';

  @override
  String get leftHand => '왼손';

  @override
  String get noItem => '아이템 없음';

  @override
  String get sword => '검';

  @override
  String get bigSword => '대검';

  @override
  String get twoHanded => '양손';

  @override
  String get rightHand => '오른손';

  @override
  String get firstBonus => '첫 번째 보너스';

  @override
  String get secondBonus => '두 번째 보너스';

  @override
  String get headGear => '머리 장비';

  @override
  String get armour => '갑옷';

  @override
  String get boots => '부츠';

  @override
  String get magic => '마법';

  @override
  String get bigMagic => '강력한 마법';

  @override
  String get helmet => '투구';

  @override
  String get bigHelmet => '대형 투구';

  @override
  String get bigArmour => '대형 갑옷';

  @override
  String get bigBoots => '대형 부츠';

  @override
  String get enterAWord => '단어를 입력하세요';

  @override
  String get blankTile => '빈\n타일';

  @override
  String get nWord => '\n단어';

  @override
  String get finish => '완료';

  @override
  String get eachCardHasANumberDeterminingItsValue =>
      '각 카드에는 값을 결정하는 숫자가 있습니다.';

  @override
  String get points => '점수';

  @override
  String pointsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '점',
      one: '점',
    );
    return '$_temp0';
  }

  @override
  String get wildDrawTwoCardDosInfo => '와일드 2장 뽑기 카드';

  @override
  String get canBeAnyColorChosenByTheCurrentPlayerIfDosInfo =>
      '현재 플레이어가 선택한 아무 색상이 될 수 있습니다. 뽑았을 경우 플레이어가 색상을 결정합니다.';

  @override
  String get canRepresentAnyNumberForItsOwnParticularColorDosInfo =>
      '해당 색상의 아무 숫자를 대체할 수 있습니다.';

  @override
  String get wildCardOneDosInfo => '와일드 # 카드';

  @override
  String get numberCards => '숫자 카드';

  @override
  String get reverseCardUnoInfo => '리버스 카드';

  @override
  String get changesTheDirectionOfPlayUnoInfo => '진행 방향을 바꿉니다.';

  @override
  String get skipCardUnoInfo => '건너뛰기 카드';

  @override
  String get drawTwoCardUnoInfo => '2장 뽑기 카드';

  @override
  String get wildCardUnoInfo => '와일드 카드';

  @override
  String get wildShuffleHandsCardUnoInfo => '와일드 셔플 핸드 카드';

  @override
  String get wildDrawFourCardUnoInfo => '와일드 4장 뽑기 카드';

  @override
  String get skipsTheNextPlayersTurnUnoInfo => '다음 플레이어의 턴을 건너뜁니다.';

  @override
  String get nextPlayerDrawsTwoCardsAndLosesTheirTurnUnoInfo =>
      '다음 플레이어가 2장을 뽑고 턴을 잃습니다.';

  @override
  String get allowsThePlayerToChooseTheColorUnoInfo => '플레이어가 색상을 선택할 수 있습니다.';

  @override
  String get changesTheColorAndForcesTheNextPlayerToDrawUnoInfo =>
      '색상을 바꾸고 다음 플레이어가 4장을 뽑게 합니다.';

  @override
  String get swapHandsWithAnyPlayerAndChooseTheColorUnoInfo =>
      '아무 플레이어와 손패를 교환하고 색상을 선택합니다.';

  @override
  String get eachCardHasANumberFrom0To9WhichUnoInfo =>
      '각 카드에는 0부터 9까지의 숫자가 있으며 이것이 카드의 값입니다.';

  @override
  String get doublesTheValueOfALetterScrabbleInfo => '글자의 점수를 2배로 합니다';

  @override
  String get tripleTheValueOfALetterScrabbleInfo => '글자의 점수를 3배로 합니다';

  @override
  String get bonusTileOrSpecialMarkerScrabbleInfo => '보너스 타일 또는 특수 마커';

  @override
  String get doublesTheValueOfAnEntireWordScrabbleInfo => '단어 전체의 점수를 2배로 합니다';

  @override
  String get tripleTheValueOfAnEntireWordScrabbleInfo => '단어 전체의 점수를 3배로 합니다';

  @override
  String get nextPlayerDraws1CardAndSkipsTurnUnoFlipInfo =>
      '다음 플레이어가 1장을 뽑고 턴을 건너뜁니다.';

  @override
  String get drawOneUnoFlipInfo => '1장 뽑기';

  @override
  String get flipCardUnoFlipInfo => '뒤집기 카드';

  @override
  String get flipsAllCardsToTheOppositeSideUnoFlipInfo => '모든 카드를 반대편으로 뒤집습니다.';

  @override
  String get drawFiveUnoFlipInfo => '5장 뽑기';

  @override
  String get nextPlayerDraws5CardsAndSkipsTurnUnoFlipInfo =>
      '다음 플레이어가 5장을 뽑고 턴을 건너뜁니다.';

  @override
  String get skipEveryoneCardUnoFlipInfo => '전원 건너뛰기 카드';

  @override
  String get skipsAllPlayersAndReturnsTurnToTheOriginalPlayerUnoFlipInfo =>
      '모든 플레이어를 건너뛰고 원래 플레이어에게 턴이 돌아옵니다.';

  @override
  String get wildDrawColorUnoFlipInfo => '와일드 드로우 컬러';

  @override
  String get nextPlayerDrawsUntilTheyGetTheChosenColorUnoFlipInfo =>
      '다음 플레이어가 선택한 색이 나올 때까지 뽑습니다.';

  @override
  String get marksADeadCharacterInfo => '사망한 캐릭터를 표시합니다';

  @override
  String get charactersGenderMaleInfo => '캐릭터 성별: 남성';

  @override
  String get charactersGenderFemaleInfo => '캐릭터 성별: 여성';

  @override
  String get cursed => '저주받음';

  @override
  String get clearance => '해제';

  @override
  String get indicatesAnActiveCurse => '활성 저주를 나타냅니다';

  @override
  String get possiblyTheRemovalOfCursesOrDebuffs => '저주 또는 디버프의 해제 가능성';

  @override
  String get buffsOrDebuffsAffectingCharactersitemsInfo =>
      '캐릭터/아이템에 영향을 미치는 버프 또는 디버프';

  @override
  String get toAllWhoCreatedThe => '만들어 주신 모든 분들께 감사드립니다';

  @override
  String get appreciation => '크레딧';

  @override
  String get play => '플레이';

  @override
  String get mode => '모드';

  @override
  String get edit => '편집';

  @override
  String get lowestScoreWins => '최저 점수 승리';

  @override
  String get highestScoreWins => '최고 점수 승리';

  @override
  String get multiplayer => '멀티플레이어';

  @override
  String get singleplayer => '싱글플레이어';

  @override
  String get score => '점수';

  @override
  String get cancel => '취소';

  @override
  String get add => '추가';

  @override
  String get playerName => '플레이어 이름';

  @override
  String get theNumberOfPlayersShouldBe => '플레이어 수는 다음이어야 합니다';

  @override
  String get gameUpTo => '목표 점수: ';

  @override
  String get gameOver => '게임 오버';

  @override
  String get continueGame => '게임 계속하기';

  @override
  String get newGameWithSamePlayers => '다시 한 판';

  @override
  String get newGame => '새 게임';

  @override
  String get returnToMenu => '메뉴로 돌아가기';

  @override
  String get winner => '승자: ';

  @override
  String get youHaveAnUnfinishedGame => '끝나지 않은 게임이 있습니다';

  @override
  String get doReturn => '돌아가기';

  @override
  String get eachCardHasANumberFrom1To9Which =>
      '각 카드에는 1부터 9까지의 숫자가 있으며 이것이 카드의 값입니다.';

  @override
  String get flipSide => '뒤집기';

  @override
  String get darkSideCardsAreReplacedWithLightOnesAndVice =>
      '어두운 면 카드가 밝은 면 카드로 교체되며 그 반대도 마찬가지입니다.';

  @override
  String get continueTitle => '계속';

  @override
  String get adding => '더하기';

  @override
  String get subtracting => '빼기';

  @override
  String get moveHistory => '이동 기록';

  @override
  String get wordModifier => '단어 수정치: ';

  @override
  String get skip => '건너뛰기';

  @override
  String get x2Word => 'x2 단어';

  @override
  String get x3Word => 'x3 단어';

  @override
  String get menu => '메뉴';

  @override
  String get couldNotLaunch => '실행할 수 없습니다';

  @override
  String get shareWithFriedns => '친구와 공유';

  @override
  String get boardBuddyIsYourUltimateBoardGameCompanion =>
      '보드 버디는 최고의 보드게임 동반자입니다';

  @override
  String get bingo => '빙고';

  @override
  String get score50ExtraPointsForUsingAll7Tiles => '7개 타일을 모두 사용하면 50점 추가';

  @override
  String get keepAwakeMode => '화면 켜짐 유지';

  @override
  String get on => '켜기';

  @override
  String get off => '끄기';

  @override
  String get myOtherApps => '다른 앱';

  @override
  String get german => '독일어';

  @override
  String get french => '프랑스어';

  @override
  String get spanish => '스페인어';

  @override
  String get options => '옵션';

  @override
  String get contractResolution => '계약 결과:';

  @override
  String get marriage => '결혼:';

  @override
  String get biddingPhase => '입찰 단계:';

  @override
  String get thousandGoal =>
      '비딩 게임에서 트릭을 이겨 가장 먼저 1000점에 도달하는 것이 목표입니다. 플레이어는 얼마나 많은 점수를 얻을 수 있는지 입찰하고 계약을 이행하려고 합니다.';

  @override
  String get thousandPreparationOne =>
      '24장의 카드 덱 사용: 모든 4가지 수트의 9, 10, 잭, 퀸, 킹, 에이스.';

  @override
  String get thousandPreparationTwo => '각 플레이어에게 7장(3인용) 또는 8장(2인용)을 나눠줍니다.';

  @override
  String get thousandPreparationThree => '중앙에 3장을 뒤집어 탈론(미망인)으로 놓습니다.';

  @override
  String get thousandBiddingPhaseOne =>
      '딜러 다음 플레이어부터 얻을 수 있다고 생각하는 점수를 입찰합니다(최소 입찰 100). 각 입찰은 이전보다 높아야 합니다(5 또는 10 단위).';

  @override
  String get thousandBiddingPhaseTwo => '더 높게 입찰하고 싶지 않으면 패스할 수 있습니다.';

  @override
  String get thousandBiddingPhaseThree =>
      '최고 입찰자가 경매에서 이기고 탈론을 가져가며 트럼프 수트를 선언합니다. 입찰자는 3장을 뒤집어 버립니다(점수는 유지).';

  @override
  String get thousandMarriageOne => '결혼은 같은 수트의 킹과 퀸을 손에 들고 있는 것입니다.';

  @override
  String get thousandMarriageTwo => '트럼프 결혼: 100점 (쌍의 첫 번째 카드를 낼 때 선언해야 함).';

  @override
  String get thousandMarriageThree => '비트럼프 결혼: 80점 (같은 규칙 적용).';

  @override
  String get thousandMarriageFour => '최소 한 트릭을 이겨야만 결혼 점수를 얻을 수 있습니다.';

  @override
  String get thousandGameTurnTitleOne =>
      '입찰자가 아무 카드나 내며 첫 트릭을 리드합니다. 다른 플레이어는 가능하면 같은 수트를 내야 합니다. 불가능하면 트럼프 카드를 내야 합니다.';

  @override
  String get thousandGameTurnTitleTwo =>
      '리드된 수트의 가장 높은 카드가 이기지만, 트럼프가 나오면 가장 높은 트럼프가 이깁니다.';

  @override
  String get thousandGameTurnTitleThree =>
      '트릭의 승자가 다음 트릭을 리드합니다. 모든 카드가 사용될 때까지 계속합니다.';

  @override
  String get ace11Points => '에이스: 11점';

  @override
  String get ten10Points => '10: 10점';

  @override
  String get king4Points => '킹: 4점';

  @override
  String get queen3Points => '퀸: 3점';

  @override
  String get jack2Points => '잭: 2점';

  @override
  String get nine0Points => '9: 0점';

  @override
  String get thousandTotalPoints => '덱의 총 점수: 120. 결혼 보너스가 있으면 추가합니다.';

  @override
  String get thousandContractResolutionOne =>
      '입찰자가 입찰 금액 이상을 얻으면: 실제 점수를 합계에 더합니다.';

  @override
  String get thousandContractResolutionTwo =>
      '입찰자가 입찰에 미달하면: 입찰 금액이 합계에서 차감됩니다(마이너스가 될 수 있음).';

  @override
  String get thousandContractResolutionThree => '다른 플레이어는 이긴 트릭의 점수를 합계에 더합니다.';

  @override
  String get thousandSpecialRulesTitleOne =>
      '통 규칙: 플레이어가 880점 이상에 도달하면 \'통 위\'에 있으며 정확히 1000점을 만들어야 하고, 그렇지 않으면 880점으로 돌아갑니다.';

  @override
  String get thousandSpecialRulesTitleTwo =>
      '일부 변형에서는 정확히 1000점이 필요합니다. 초과하면 880점 또는 이전 점수로 리셋됩니다.';

  @override
  String get thousandVictoryRule =>
      '가장 먼저 1000점(또는 하우스 규칙에 따라 정확히 1000점)에 도달한 플레이어가 승리합니다.';

  @override
  String get currentCount => '현재 카운트:';

  @override
  String get currentBet => '현재 입찰:';

  @override
  String get pass => '패스';

  @override
  String get ace => '에이스';

  @override
  String get king => '킹';

  @override
  String get queen => '퀸';

  @override
  String get jack => '잭';

  @override
  String get didYouEnter => '도달했습니까';

  @override
  String get yes => '예';

  @override
  String get no => '아니요';

  @override
  String get yourBet => '당신의 입찰';

  @override
  String get clear => '지우기';

  @override
  String get confirm => '확인';

  @override
  String get pointsConfirmed => '점수 확인됨';

  @override
  String get whoGoesFirst => '누가 먼저 딜합니까?';

  @override
  String didPlayerReachBid(String playerName, int winningBid) {
    return '$playerName이(가) 입찰($winningBid점)에 도달했습니까?';
  }

  @override
  String get playerOnBarrel => '통 위의 플레이어:';

  @override
  String get playersOnBarrel => '통 위의 플레이어들:';

  @override
  String get catan => '카탄';

  @override
  String get catanGameGoal =>
      '정착지, 도시, 도로를 건설하고 특수 카드를 획득하여 가장 먼저 10 승리 점수에 도달하세요.';

  @override
  String get catanComponentsOne =>
      '19개 지형 헥스 (숲 4, 곡물 4, 목초지 4, 산 3, 언덕 3, 사막 1)';

  @override
  String get catanComponentsTwo => '6개 바다 프레임 조각';

  @override
  String get catanComponentsThree => '9개 항구 조각';

  @override
  String get catanComponentsFour => '18개 숫자 토큰';

  @override
  String get catanComponentsFive => '95장 자원 카드 (각 19장: 목재, 벽돌, 양모, 곡물, 광석)';

  @override
  String get catanComponentsSix => '25장 개발 카드';

  @override
  String get catanComponentsSeven => '플레이어 말: 플레이어당 정착지 5개, 도시 4개, 도로 15개';

  @override
  String get catanComponentsEight => '2장 특수 카드: 최장 도로, 최대 군대';

  @override
  String get catanComponentsNine => '도적 1개, 주사위 2개';

  @override
  String get catanPreparationOne => '바다 프레임 안에 지형 헥스로 보드를 조립합니다';

  @override
  String get catanPreparationTwo => '헥스 위에 숫자 토큰을 놓습니다 (사막 제외)';

  @override
  String get catanPreparationThree => '사막 헥스에 도적을 놓습니다';

  @override
  String get catanPreparationFour => '각 플레이어가 역순으로 정착지 2개와 도로 2개를 배치합니다';

  @override
  String get resources => '자원:';

  @override
  String get catanResourcesOne => '숲 – 목재 (나무)';

  @override
  String get catanResourcesTwo => '언덕 – 벽돌 (점토)';

  @override
  String get catanResourcesThree => '목초지 – 양모 (양)';

  @override
  String get catanResourcesFour => '밭 – 곡물 (밀)';

  @override
  String get catanResourcesFive => '산 – 광석';

  @override
  String get catanResourcesSix => '사막 – 자원 없음';

  @override
  String get catanGameTurnOne =>
      '주사위 굴리기: 해당 숫자의 헥스에 정착지/도시가 있는 모든 플레이어가 자원을 받습니다';

  @override
  String get catanGameTurnTwo =>
      '거래: 다른 플레이어와 자원을 교환하거나 항구를 이용합니다 (4:1 또는 특수 비율)';

  @override
  String get catanGameTurnThree =>
      '건설: 자원을 사용하여 도로, 정착지, 도시를 건설하거나 개발 카드를 구매합니다';

  @override
  String get buildingCosts => '건설 비용:';

  @override
  String get catanBuildingCostsOne => '도로: 목재 1 + 벽돌 1';

  @override
  String get catanBuildingCostsTwo => '정착지: 목재 1 + 벽돌 1 + 양모 1 + 곡물 1 (1점)';

  @override
  String get catanBuildingCostsThree => '도시 (업그레이드): 곡물 2 + 광석 3 (2점)';

  @override
  String get catanBuildingCostsFour => '개발 카드: 양모 1 + 곡물 1 + 광석 1';

  @override
  String get developmentCards => '개발 카드:';

  @override
  String get catanDevelopmentCardsOne =>
      '기사 (14): 도적을 이동하고 인접 플레이어에게서 자원 1개를 가져옵니다';

  @override
  String get catanDevelopmentCardsTwo => '승리 점수 (5): 1점, 승리할 때까지 비공개';

  @override
  String get catanDevelopmentCardsThree => '도로 건설 (2): 무료로 도로 2개를 건설합니다';

  @override
  String get catanDevelopmentCardsFour =>
      '독점 (2): 자원을 지정하면 모든 플레이어가 해당 자원을 줍니다';

  @override
  String get theRobberRolling7 => '도적 (7이 나왔을 때):';

  @override
  String get catanTheRobberRolling7One => '7장 초과 카드를 가진 플레이어는 반(내림)을 버려야 합니다';

  @override
  String get catanTheRobberRolling7Two => '도적을 아무 헥스로 이동합니다 (사막 제외)';

  @override
  String get catanTheRobberRolling7Three =>
      '해당 헥스에 정착지/도시가 있는 플레이어에게서 랜덤으로 자원 1개를 가져옵니다';

  @override
  String get catanTheRobberRolling7Four => '도적이 있는 헥스는 자원을 생산하지 않습니다';

  @override
  String get specialCards2VpEach => '특수 카드 (각 2점):';

  @override
  String get catanSpecialCards2VpEachOne =>
      '최장 도로: 연속 도로 5개 이상을 가진 첫 번째 플레이어 (빼앗길 수 있음)';

  @override
  String get catanSpecialCards2VpEachTwo =>
      '최대 군대: 기사 카드 3장 이상을 사용한 첫 번째 플레이어 (빼앗길 수 있음)';

  @override
  String get buildingRules => '건설 규칙:';

  @override
  String get catanBuildingRulesOne => '도로는 기존 도로, 정착지 또는 도시에 연결되어야 합니다';

  @override
  String get catanBuildingRulesTwo => '정착지는 다른 정착지/도시로부터 최소 2칸 떨어져야 합니다';

  @override
  String get catanBuildingRulesThree => '정착지는 자신의 도로 네트워크에 연결되어야 합니다';

  @override
  String get catanBuildingRulesFour => '도시는 기존 정착지를 대체합니다';

  @override
  String get trading => '거래:';

  @override
  String get catanTradingOne => '국내 거래: 자신의 턴에 다른 플레이어와 자유롭게 교환 협상';

  @override
  String get catanTradingTwo => '해상 거래: 은행과 4:1 (같은 자원 4개로 원하는 자원 1개)';

  @override
  String get catanTradingThree => '항구 거래: 일반 3:1 또는 특정 자원 2:1 항구';

  @override
  String get catanScoringOne => '정착지: 1점';

  @override
  String get catanScoringTwo => '도시: 2점';

  @override
  String get catanScoringThree => '최장 도로: 2점';

  @override
  String get catanScoringFour => '최대 군대: 2점';

  @override
  String get catanScoringFive => '승리 점수 카드: 각 1점';

  @override
  String get catanVictoryRule =>
      '자신의 턴에 가장 먼저 10 승리 점수에 도달한 플레이어가 승리합니다. 자신의 턴에 승리를 선언해야 합니다.';

  @override
  String get catanTrademarkNotice => 'catan®은 catan gmbh의 상표입니다.';

  @override
  String get wordIsTooLongMaximum15LettersAllowed =>
      '단어가 너무 깁니다. 최대 15글자까지 허용됩니다';

  @override
  String get settlement => '정착지';

  @override
  String get buildANewSettlementOnAnIntersection => '교차점에 새 정착지를 건설합니다';

  @override
  String get city => '도시';

  @override
  String get upgradeASettlementToACity1Point => '정착지를 도시로 업그레이드 (+1점)';

  @override
  String get victoryPointCard => '승리 점수 카드';

  @override
  String get developmentCardWorth1VictoryPoint => '1 승리 점수의 개발 카드';

  @override
  String get longestRoad => '최장 도로';

  @override
  String get awardedToThePlayerWith5ConnectedRoads =>
      '연속 도로 5개 이상을 가진 플레이어에게 수여';

  @override
  String get largestArmy => '최대 군대';

  @override
  String get awardedToThePlayerWith3KnightCardsPlayed =>
      '기사 카드 3장 이상을 사용한 플레이어에게 수여';

  @override
  String get mapGenerator => '맵 생성기';

  @override
  String get rollDiceLocale => '주사위 굴리기';

  @override
  String get seaSaltPaper => 'sea salt & paper';

  @override
  String get seaSaltPaperGameObjectiveDescription =>
      '카드를 모아 조합을 만들고 점수를 얻으세요. 전략적으로 라운드를 끝내 먼저 목표 점수에 도달하세요.';

  @override
  String get seaSaltPaperPreparationShuffle => '모든 카드를 섞어 중앙에 뒤집어 놓습니다.';

  @override
  String get seaSaltPaperPreparationDiscard => '2장을 앞면으로 뒤집어 버리는 더미 2개를 만듭니다.';

  @override
  String get seaSaltPaperPreparationStartPlayer => '시작 플레이어를 정합니다.';

  @override
  String get seaSaltPaperTurnDescription => '자신의 턴에 두 가지 행동 중 하나를 선택합니다:';

  @override
  String get seaSaltPaperTurnDrawTwo => '덱에서 2장을 뽑고 1장을 가지고 나머지를 버리는 더미에 놓습니다.';

  @override
  String get seaSaltPaperTurnTakeDiscard => '버리는 더미 중 하나에서 맨 위 카드를 가져갑니다.';

  @override
  String get seaSaltPaperDuoCardsTitle => '듀오 카드:';

  @override
  String get seaSaltPaperDuoCardsDescription =>
      '행동 후 일치하는 쌍을 내서 특수 효과를 발동할 수 있습니다:';

  @override
  String get seaSaltPaperDuoCrab => '게 듀오: 버리는 더미 하나를 살펴보고 아무 카드나 가져갑니다.';

  @override
  String get seaSaltPaperDuoBoat => '배 듀오: 즉시 추가 턴을 합니다.';

  @override
  String get seaSaltPaperDuoFish => '물고기 듀오: 덱에서 맨 위 카드를 뽑습니다.';

  @override
  String get seaSaltPaperDuoShark => '상어 + 수영 선수 듀오: 상대의 손에서 카드 1장을 가져옵니다.';

  @override
  String get seaSaltPaperEndRoundTitle => '라운드 종료:';

  @override
  String get seaSaltPaperEndRoundDescription =>
      '7점 이상일 때 다음 중 하나를 선택하여 라운드를 종료할 수 있습니다:';

  @override
  String get seaSaltPaperStopOption =>
      '중지: 라운드가 즉시 종료됩니다. 모든 플레이어가 카드 점수를 계산합니다.';

  @override
  String get seaSaltPaperLastChanceOption =>
      '라스트 찬스: 각 상대에게 한 턴씩 더 줍니다. 여전히 최고 점수라면 색상 다수 보너스를 얻습니다. 누군가가 이기면 색상 다수만 얻습니다.';

  @override
  String get seaSaltPaperScoringTitle => '점수:';

  @override
  String get seaSaltPaperScoringPairs => '쌍과 조합은 종류에 따라 점수를 얻습니다.';

  @override
  String get seaSaltPaperScoringCollections =>
      '컬렉션(조개, 펭귄, 문어)은 카드가 많을수록 더 많은 점수를 얻습니다.';

  @override
  String get seaSaltPaperScoringColorMajority => '색상 다수: 가장 많은 색상의 카드당 보너스 1점.';

  @override
  String get seaSaltPaperScoringMermaid => '인어: 인어 카드 4장을 모두 모으면 즉시 승리!';

  @override
  String get seaSaltPaperVictory2Players => '2인: 먼저 40점에 도달하면 승리.';

  @override
  String get seaSaltPaperVictory3Players => '3인: 먼저 35점에 도달하면 승리.';

  @override
  String get seaSaltPaperVictory4Players => '4인: 먼저 30점에 도달하면 승리.';

  @override
  String get seaSaltPaperTrademarkNotice =>
      'sea salt & paper®는 studio bombyx의 상표입니다. bruno cathala와 théo rivière가 디자인했습니다.';

  @override
  String get seaSaltPaperShells => '조개';

  @override
  String get seaSaltPaperOctopuses => '문어';

  @override
  String get seaSaltPaperPenguins => '펭귄';

  @override
  String get seaSaltPaperSailors => '선원';

  @override
  String get collection => '컬렉션';

  @override
  String get colorMajority => '색상 다수';

  @override
  String get enterNumberOfCards => '가장 많은 색상의 카드 수를 입력하세요';

  @override
  String get card => '카드';

  @override
  String get cards => '카드';

  @override
  String get collectsFourMermaids => '인어 4장을 모아 승리!';

  @override
  String get numberButtons => '숫자 버튼';

  @override
  String get numberButtonsDescription =>
      '기본 카드(게, 배, 물고기, 상어, 수영 선수, 선원, 선장, 등대)와 그 조합에 사용합니다. 총 점수에 해당하는 버튼을 누르세요.';

  @override
  String get mermaidVictory => '인어 승리';

  @override
  String get custom => '(사용자 지정)';

  @override
  String get unoZero => 'uno zero';

  @override
  String get unoZeroActionDoubleDrawTwo =>
      'double draw 2: 두 사람에게 2장짜리 열을 하나씩 넣게 하거나, 한 사람에게 두 열을 넣게 합니다. 차례를 쉬는 사람은 없습니다.';

  @override
  String get unoZeroActionDrawTwo => 'draw 2: 다음 사람은 뒷면 2장을 새 열로 넣고 차례를 쉽니다.';

  @override
  String get unoZeroActionInGrid =>
      '액션 카드는 버린 카드 더미의 맨 위일 때만 효과가 있습니다. 격자에서는 카드에 적힌 점수입니다.';

  @override
  String get unoZeroActionReverse => 'reverse: 진행 방향을 바꿉니다.';

  @override
  String get unoZeroActionSkip => 'skip: 다음 사람은 차례를 쉽니다.';

  @override
  String get unoZeroClearColumn => '세로 열의 두 카드가 색이나 숫자가 같으면 그 열을 버릴 수 있습니다.';

  @override
  String get unoZeroClearColumnTitle => '열:';

  @override
  String get unoZeroEndRound =>
      '한 사람의 카드가 모두 앞면이 되면 라운드가 끝납니다. 모두 나머지를 뒤집고, 맞는 열을 치운 뒤 남은 카드를 더합니다. 빈 격자는 0점입니다. 그 라운드에서 가장 낮은 점수가 다음 라운드를 시작합니다.';

  @override
  String get unoZeroEndRoundTitle => '라운드 종료:';

  @override
  String get unoZeroGameObjectiveDescription =>
      '점수를 최대한 낮게 유지합니다. 표준은 9라운드이며, 시작할 때 고른 라운드 수에서 끝납니다. 총점이 가장 낮은 사람이 이깁니다.';

  @override
  String get unoZeroHistory => '기록';

  @override
  String get unoZeroLeading => '선두';

  @override
  String get unoZeroOk => '확인';

  @override
  String get unoZeroPreparationDeal =>
      '각 플레이어에게 뒷면으로 6장씩 나눕니다. 나머지는 드로우 더미입니다. 맨 위 카드를 뒤집어 버린 카드 더미를 만듭니다. 액션 카드면 무시하고 다음 카드를 뒤집습니다.';

  @override
  String get unoZeroPreparationFirstPlayer =>
      '딜러의 왼쪽 사람부터 시작합니다. 진행은 시계 방향입니다.';

  @override
  String get unoZeroPreparationGrid =>
      '6장을 뒷면의 2×3 격자로 놓습니다. 각자 카드 한 장을 앞면으로 뒤집습니다.';

  @override
  String get unoZeroRoundLeft => '남음';

  @override
  String get unoZeroRounds => '라운드';

  @override
  String get unoZeroScoringNumbers => '숫자 카드 0–6은 적힌 숫자만큼입니다.';

  @override
  String get unoZeroScoringTitle => '점수:';

  @override
  String get unoZeroThisRound => '이번 라운드';

  @override
  String get unoZeroTied => '무승부';

  @override
  String get unoZeroTrademarkNotice =>
      'uno zero® / uno golf®는 mattel의 등록 상표입니다.';

  @override
  String get unoZeroTurnDiscardPile => '버린 카드 더미에서 가져온 카드는 반드시 격자에 놓습니다.';

  @override
  String get unoZeroTurnDraw => '자기 차례에는 드로우 더미나 버린 카드 더미의 맨 위 카드를 가져옵니다.';

  @override
  String get unoZeroTurnKeep =>
      '드로우 더미에서 가져온 카드는 남기고 격자의 아무 카드와 바꾸거나, 버리고 뒷면 카드 한 장을 뒤집습니다.';

  @override
  String get unoZeroUnoCall =>
      '뒷면 카드가 한 장 남으면 uno라고 말합니다. 다음 차례 전에 걸리면 뒷면 2장을 새 열로 넣습니다.';

  @override
  String get unoZeroUnoCallTitle => 'uno:';

  @override
  String get unoZeroVictory =>
      '고른 라운드 수 뒤에 총점이 가장 낮은 사람이 이깁니다. 기본은 9라운드입니다. 그 가장 낮은 총점을 함께 가진 경우에만 무승부입니다.';
}
