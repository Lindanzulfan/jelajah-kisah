import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../../story/domain/story.dart';
import '../domain/word_index.dart';

/// Teks halaman dengan sorotan kata yang sedang dibacakan (BCA-01).
/// Hanya widget ini yang mendengarkan [activeWordIndex], dan dibungkus
/// [RepaintBoundary] supaya halaman lain tidak ikut digambar ulang.
class HighlightedText extends StatefulWidget {
  const HighlightedText({
    super.key,
    required this.words,
    required this.activeWordIndex,
    required this.style,
    this.onWordTap,
  });

  final List<Word> words;
  final ValueListenable<int> activeWordIndex;
  final TextStyle style;

  /// Null jika kata tidak bisa diketuk.
  final ValueChanged<int>? onWordTap;

  @override
  State<HighlightedText> createState() => _HighlightedTextState();
}

class _HighlightedTextState extends State<HighlightedText> {
  final _textKey = GlobalKey();
  late List<int> _offsets = wordOffsetsOf(widget.words);

  @override
  void didUpdateWidget(HighlightedText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.words, widget.words)) {
      _offsets = wordOffsetsOf(widget.words);
    }
  }

  void _handleTap(TapUpDetails details) {
    final onTap = widget.onWordTap;
    final paragraph = _textKey.currentContext?.findRenderObject();
    if (onTap == null || paragraph is! RenderParagraph) return;
    final position = paragraph.getPositionForOffset(details.localPosition);
    final index = wordIndexAtOffset(_offsets, position.offset);
    if (index < 0) return;
    // Ketukan di spasi setelah kata terakhir sebuah baris tidak dihitung.
    final end = _offsets[index] + widget.words[index].text.length;
    if (position.offset > end) return;
    onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Sorotan memakai latar dan garis bawah, bukan warna saja, dan tidak
    // mengubah lebar kata supaya baris tidak bergeser.
    final activeStyle = widget.style.copyWith(
      backgroundColor: scheme.secondaryContainer,
      decoration: TextDecoration.underline,
      decorationColor: scheme.onSecondaryContainer,
      decorationThickness: 2,
    );
    // Kata kamus diberi garis bawah putus-putus dan bisa diketuk (BCA-03).
    final dictionaryStyle = widget.style.copyWith(
      decoration: TextDecoration.underline,
      decorationStyle: TextDecorationStyle.dashed,
      decorationColor: scheme.primary,
      decorationThickness: 2,
    );
    return Semantics(
      label: widget.words.map((w) => w.text).join(' '),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: widget.onWordTap == null ? null : _handleTap,
        child: RepaintBoundary(
          child: ValueListenableBuilder<int>(
            valueListenable: widget.activeWordIndex,
            builder: (context, active, _) => RichText(
              key: _textKey,
              textScaler: MediaQuery.textScalerOf(context),
              text: TextSpan(style: widget.style, children: [
                for (var i = 0; i < widget.words.length; i++) ...[
                  if (i > 0) const TextSpan(text: ' '),
                  TextSpan(
                    text: widget.words[i].text,
                    style: i == active
                        ? activeStyle
                        : widget.words[i].dictKey != null
                            ? dictionaryStyle
                            : null,
                  ),
                ],
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
