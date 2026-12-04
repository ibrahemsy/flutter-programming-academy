import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Lightweight offline Markdown renderer for lesson bodies.
///
/// Supports the Markdown used by the curriculum assets: headings, paragraphs,
/// ordered and unordered lists, block quotes, fenced code and inline emphasis.
class LessonMarkdown extends StatelessWidget {
  final String data;
  final Color accentColor;
  final double fontSize;

  const LessonMarkdown({
    super.key,
    required this.data,
    required this.accentColor,
    this.fontSize = 15,
  });

  @override
  Widget build(BuildContext context) {
    final lines = data.replaceAll('\r\n', '\n').split('\n');
    final widgets = <Widget>[];
    final codeLines = <String>[];
    var inCode = false;

    void flushCode() {
      widgets.add(
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF172033),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText(
                codeLines.join('\n'),
                style: GoogleFonts.robotoMono(
                  color: const Color(0xFFE5E7EB),
                  fontSize: fontSize - 1,
                  height: 1.55,
                ),
              ),
            ),
          ),
        ),
      );
      codeLines.clear();
    }

    for (final rawLine in lines) {
      final line = rawLine.trimRight();
      if (line.trimLeft().startsWith('```')) {
        if (inCode) {
          flushCode();
          inCode = false;
        } else {
          inCode = true;
        }
        continue;
      }
      if (inCode) {
        codeLines.add(line);
        continue;
      }

      final trimmed = line.trim();
      if (trimmed.isEmpty) {
        widgets.add(const SizedBox(height: 7));
        continue;
      }

      final heading = RegExp(r'^(#{1,3})\s+(.+)$').firstMatch(trimmed);
      if (heading != null) {
        final level = heading.group(1)!.length;
        final text = heading.group(2)!;
        widgets.add(
          Padding(
            padding: EdgeInsets.only(top: level == 1 ? 14 : 9, bottom: 5),
            child: SelectableText.rich(
              TextSpan(
                children: _inlineSpans(
                  text,
                  baseStyle: GoogleFonts.cairo(
                    fontSize: fontSize + (level == 1 ? 4 : level == 2 ? 2 : 1),
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                    height: 1.5,
                  ),
                ),
              ),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.start,
            ),
          ),
        );
        continue;
      }

      final bullet = RegExp(r'^[-*]\s+(.+)$').firstMatch(trimmed);
      if (bullet != null) {
        widgets.add(
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, bottom: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8, top: 7),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: accentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Expanded(
                  child: SelectableText.rich(
                    TextSpan(
                      children: _inlineSpans(
                        bullet.group(1)!,
                        baseStyle: _bodyStyle(),
                      ),
                    ),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        );
        continue;
      }

      final numbered = RegExp(r'^(\d+)\.\s+(.+)$').firstMatch(trimmed);
      if (numbered != null) {
        widgets.add(
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, bottom: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${numbered.group(1)}.',
                  style: GoogleFonts.cairo(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                    height: 1.7,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SelectableText.rich(
                    TextSpan(
                      children: _inlineSpans(
                        numbered.group(2)!,
                        baseStyle: _bodyStyle(),
                      ),
                    ),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        );
        continue;
      }

      if (trimmed.startsWith('> ')) {
        widgets.add(
          Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            padding: const EdgeInsetsDirectional.only(
              start: 12,
              top: 8,
              bottom: 8,
              end: 10,
            ),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.07),
              borderRadius: BorderRadius.circular(8),
              border: BorderDirectional(
                start: BorderSide(color: accentColor, width: 3),
              ),
            ),
            child: SelectableText.rich(
              TextSpan(
                children: _inlineSpans(
                  trimmed.substring(2),
                  baseStyle: _bodyStyle().copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.start,
            ),
          ),
        );
        continue;
      }

      widgets.add(
        SelectableText.rich(
          TextSpan(
            children: _inlineSpans(trimmed, baseStyle: _bodyStyle()),
          ),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.start,
        ),
      );
    }

    if (inCode) flushCode();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: widgets,
      ),
    );
  }

  TextStyle _bodyStyle() => GoogleFonts.cairo(
        fontSize: fontSize,
        height: 1.75,
        color: const Color(0xFF263238),
      );

  List<InlineSpan> _inlineSpans(
    String text, {
    required TextStyle baseStyle,
  }) {
    final spans = <InlineSpan>[];
    final pattern = RegExp(r'(\*\*.+?\*\*|`[^`]+`|\*[^*]+\*)');
    var cursor = 0;

    for (final match in pattern.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(
          text: text.substring(cursor, match.start),
          style: baseStyle,
        ));
      }

      final token = match.group(0)!;
      if (token.startsWith('**')) {
        spans.add(TextSpan(
          text: token.substring(2, token.length - 2),
          style: baseStyle.copyWith(fontWeight: FontWeight.bold),
        ));
      } else if (token.startsWith('`')) {
        spans.add(TextSpan(
          text: token.substring(1, token.length - 1),
          style: GoogleFonts.robotoMono(
            fontSize: fontSize - 1,
            color: const Color(0xFF6D28D9),
            backgroundColor: const Color(0xFFF1F5F9),
          ),
        ));
      } else {
        spans.add(TextSpan(
          text: token.substring(1, token.length - 1),
          style: baseStyle.copyWith(fontStyle: FontStyle.italic),
        ));
      }
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor), style: baseStyle));
    }
    return spans;
  }
}
