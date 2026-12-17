import 'package:board_buddy/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:board_buddy/config/theme/app_theme.dart';

class InfoRowWidget extends StatelessWidget {
  final BuildContext context;
  final String cardName;
  final Widget? icon;
  final String title;
  final String points;
  final String description;
  final bool isScrabble;
  final bool simpleMode;

  const InfoRowWidget({
    super.key,
    required this.context,
    this.cardName = '',
    this.icon,
    this.title = '',
    this.points = '',
    required this.description,
    this.isScrabble = false,
    this.simpleMode = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = UIThemes.of(context);

    final bool isSimple = simpleMode || (title.isEmpty && points.isEmpty);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment:
            isSimple ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 30,
            height: 30,
            child: Center(
              child: icon ??
                  Text(
                    cardName,
                    style: isScrabble ? theme.display7 : theme.display2,
                    textAlign: TextAlign.center,
                  ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: isSimple
                ? Text(
                    description,
                    style: theme.display2.copyWith(
                      color: theme.secondaryTextColor,
                    ),
                  )
                : RichText(
                    text: TextSpan(
                      style: theme.display2,
                      children: [
                        if (title.isNotEmpty && points.isNotEmpty)
                          TextSpan(
                            text:
                                '$title\n($points ${S.of(context).pointsCount(int.tryParse(points) ?? 0)})\n',
                            style:
                                theme.display2.copyWith(color: theme.textColor),
                          ),
                        if (title.isNotEmpty && points.isEmpty)
                          TextSpan(
                            text: '$title\n',
                            style:
                                theme.display2.copyWith(color: theme.textColor),
                          ),
                        TextSpan(
                          text: description,
                          style: theme.display2.copyWith(
                            color: theme.secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
