import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/lesson_note_repository.dart';
import 'freehand_canvas_widget.dart';
import 'wysiwyg_note_editor.dart';

enum NoteEditorMode { wysiwyg, freehand }

class NotesWorkspace extends ConsumerStatefulWidget {
  const NotesWorkspace({
    super.key,
    required this.chunkId,
    required this.programId,
  });

  final int chunkId;
  final int programId;

  @override
  ConsumerState<NotesWorkspace> createState() => _NotesWorkspaceState();
}

class _NotesWorkspaceState extends ConsumerState<NotesWorkspace> {
  NoteEditorMode _mode = NoteEditorMode.wysiwyg;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(lessonNoteRepositoryProvider);

    return FutureBuilder(
      future: repo.getNoteForChunk(widget.chunkId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final note = snapshot.data;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  SegmentedButton<NoteEditorMode>(
                    segments: const [
                      ButtonSegment(
                        value: NoteEditorMode.wysiwyg,
                        icon: Icon(Icons.notes_rounded),
                        label: Text('Text'),
                      ),
                      ButtonSegment(
                        value: NoteEditorMode.freehand,
                        icon: Icon(Icons.draw_rounded),
                        label: Text('Freehand'),
                      ),
                    ],
                    selected: {_mode},
                    onSelectionChanged: (sel) {
                      setState(() => _mode = sel.first);
                    },
                  ),
                  const Spacer(),
                  Text(
                    'Auto-saved',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _mode == NoteEditorMode.wysiwyg
                  ? WysiwygNoteEditor(
                      key: ValueKey('wysiwyg_${widget.chunkId}'),
                      initialDeltaJson: note?.quillDeltaJson,
                      onSave: (deltaJson, plain) => repo.saveQuillDelta(
                        chunkId: widget.chunkId,
                        programId: widget.programId,
                        deltaJson: deltaJson,
                        plainTextPreview: plain,
                      ),
                    )
                  : FreehandCanvasWidget(
                      key: ValueKey('freehand_${widget.chunkId}'),
                      initialData:
                          FreehandDrawingData.fromJsonString(note?.strokesJson),
                      onChanged: (data) => repo.saveFreehand(
                        chunkId: widget.chunkId,
                        programId: widget.programId,
                        data: data,
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
