import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class _ExpandableController with ChangeNotifier {
  bool expanded = false;
  void toggle() {
    expanded = !expanded;
    notifyListeners();
  }
}

class ExpandableText extends StatelessWidget {
  final String text;
  final int trimLines;
  final TextStyle? style;

  const ExpandableText(
    this.text, {
    super.key,
    this.trimLines = 5,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ChangeNotifierProvider(
      create: (_) => _ExpandableController(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // cek apakah teks overflow saat collapsed
          final span = TextSpan(text: text, style: style);
          final tp = TextPainter(
            text: span,
            maxLines: trimLines,
            textDirection: TextDirection.ltr,
          )..layout(maxWidth: constraints.maxWidth);
          final exceeded = tp.didExceedMaxLines;

          return Consumer<_ExpandableController>(
            builder: (context, ctrl, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedCrossFade(
                  firstChild: Text(
                    text,
                    maxLines: trimLines,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                  secondChild: Text(text, style: style),
                  crossFadeState: ctrl.expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 200),
                  firstCurve: Curves.easeOut,
                  secondCurve: Curves.easeIn,
                ),
                if (exceeded) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: ctrl.toggle,
                    icon: Icon(
                      ctrl.expanded ? Icons.expand_less : Icons.expand_more,
                      color: cs.primary,
                    ),
                    label: Text(
                      ctrl.expanded ? 'Lebih sedikit' : 'Selengkapnya',
                      style: TextStyle(color: cs.primary),
                    ),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
