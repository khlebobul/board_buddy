import 'package:board_buddy/features/games/sea_salt_paper/widgets/collection_dialog.dart';
import 'package:board_buddy/l10n/l10n.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('collection names follow the active language', (tester) async {
    for (final locale in S.supportedLocales) {
      await tester.pumpWidget(MaterialApp(
        locale: locale,
        supportedLocales: S.supportedLocales,
        localizationsDelegates: S.localizationsDelegates,
        home: CollectionDialog(onPointsSelected: (_) {}),
      ));
      await tester.pumpAndSettle();

      final strings = lookupS(locale);
      for (final name in [
        strings.seaSaltPaperShells,
        strings.seaSaltPaperOctopuses,
        strings.seaSaltPaperPenguins,
        strings.seaSaltPaperSailors,
      ]) {
        expect(find.text(name), findsOneWidget, reason: locale.toString());
      }
    }
  });
}
