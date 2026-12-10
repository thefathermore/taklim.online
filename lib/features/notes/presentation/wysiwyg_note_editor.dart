import 'dart:async';
import 'dart:convert';

import 'package:flutter_quill/flutter_quill.dart';
import 'package:material_ui/material_ui.dart';

class WysiwygNoteEditor extends StatefulWidget {
  const WysiwygNoteEditor({
    super.key,
    required this.initialDeltaJson,
    required this.onSave,
  });

  final String? initialDeltaJson;
  final Future<void> Function(String deltaJson, String plainText) onSave;

  @override
  State<WysiwygNoteEditor> createState() => _WysiwygNoteEditorState();
}

class _WysiwygNoteEditorState extends State<WysiwygNoteEditor> {
  late final QuillController _controller;
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = _buildController(widget.initialDeltaJson);
    _controller.document.changes.listen((_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), _flushSave);
    });
  }

  QuillController _buildController(String? deltaJson) {
    if (deltaJson != null && deltaJson.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(deltaJson) as List<dynamic>;
        return QuillController(
          document: Document.fromJson(decoded),
          selection: const TextSelection.collapsed(offset: 0),
        );
      } catch (_) {}
    }
    return QuillController.basic();
  }

  Future<void> _flushSave() async {
    final json = jsonEncode(_controller.document.toDelta().toJson());
    final plain = _controller.document.toPlainText().trim();
    await widget.onSave(json, plain);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _flushSave();
    _controller.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: QuillSimpleToolbar(
            controller: _controller,
            config: const QuillSimpleToolbarConfig(
              showFontFamily: false,
              showFontSize: false,
              showColorButton: false,
              showBackgroundColorButton: false,
              showInlineCode: false,
              showCodeBlock: false,
              showSubscript: false,
              showSuperscript: false,
              showLink: false,
              showSearchButton: false,
              showClearFormat: false,
              showAlignmentButtons: false,
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            child: QuillEditor.basic(
              controller: _controller,
              focusNode: _focusNode,
              scrollController: _scrollController,
              config: const QuillEditorConfig(
                placeholder: 'Write your key takeaways here...',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
