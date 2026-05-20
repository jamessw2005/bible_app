
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/highlight_toolbar.dart';
import '../services/highlight_service.dart';
import 'package:provider/provider.dart';
import '../controllers/font_size_controller.dart';

class VerseTile extends StatefulWidget {
  final Map verse;
  final Map highlights;

  final int bookId;
  final int chapter;
  final String bookName;

  final Function(Map) onHighlightChanged;

  const VerseTile({
    super.key,
    required this.verse,
    required this.highlights,
    required this.bookId,
    required this.chapter,
    required this.bookName,
    required this.onHighlightChanged,
  });

  @override
  State<VerseTile> createState() => _VerseTileState();
}

class _VerseTileState extends State<VerseTile>
    with AutomaticKeepAliveClientMixin {

  Map? highlight;

  String get keyId =>
      "${widget.bookId}_${widget.chapter}_${widget.verse['verse']}";

  @override
  void initState() {
    super.initState();
    highlight = widget.highlights[keyId];
  }

  @override
  void didUpdateWidget(covariant VerseTile oldWidget) {
    super.didUpdateWidget(oldWidget);

    highlight = widget.highlights[keyId];
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final fontController = Provider.of<FontSizeController>(context);

    return RepaintBoundary(
      child: GestureDetector(
        onLongPress: () {

          showModalBottomSheet(
            context: context,
            builder: (_) => HighlightToolbar(

              bookId: widget.bookId,
              chapter: widget.chapter,
              verse: widget.verse['verse'],
              text: widget.verse['text'],
              bookName: widget.bookName,

              /// SAVE HIGHLIGHT
              onHighlight: (color, style) async {

                await HighlightService.save(
                  widget.bookId,
                  widget.chapter,
                  widget.verse['verse'],
                  color.value,
                  style,
                  widget.verse['text'],
                  widget.bookName,
                );

                final newHighlight = {
                  "color": color.value,
                  "style": style,
                };

                setState(() {
                  highlight = newHighlight;
                });

                widget.onHighlightChanged({
                  "verse": widget.verse['verse'],
                  "highlight": newHighlight,
                });

              },

              /// REMOVE HIGHLIGHT
              onRemove: () async {

                await HighlightService.remove(
                  widget.bookId,
                  widget.chapter,
                  widget.verse['verse'],
                );

                setState(() {
                  highlight = null;
                });

                widget.onHighlightChanged({
                  "verse": widget.verse['verse'],
                  "highlight": null,
                });

              },

            ),
          );

        },

        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),

          child: RichText(

            text: TextSpan(

              style: GoogleFonts.notoSerif(
                fontSize: fontController.fontSize,
                height: 1.8,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),

              children: [

                /// Verse Number
                TextSpan(
                  text: "${widget.verse['verse']} ",
                  style: TextStyle(
                    color: Colors.grey,

                    backgroundColor:
                        highlight?['style'] == "bg"
                            ? Color(highlight!['color'])
                                .withOpacity(0.35)
                            : null,

                    decoration:
                        highlight?['style'] == "underline"
                            ? TextDecoration.underline
                            : null,
                  ),
                ),

                /// Verse Text
                TextSpan(
                  text: widget.verse['text'],
                  style: TextStyle(
                    backgroundColor:
                        highlight?['style'] == "bg"
                            ? Color(highlight!['color'])
                                .withOpacity(0.35)
                            : null,

                    decoration:
                        highlight?['style'] == "underline"
                            ? TextDecoration.underline
                            : null,
                  ),
                ),

              ],

            ),

          ),

        ),

      ),

    );

  }

  @override
  bool get wantKeepAlive => true;
}