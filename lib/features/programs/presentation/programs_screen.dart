import 'package:cached_network_image/cached_network_image.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/youtube_url_parser.dart';
import '../../documents/application/pdf_chunk_matcher.dart';
import '../application/program_service.dart';
import '../data/youtube_metadata_source.dart';
import 'manual_transcript_sheet.dart';

class ProgramsScreen extends ConsumerStatefulWidget {
  const ProgramsScreen({super.key, this.initialCreateArgs});

  final Map<String, dynamic>? initialCreateArgs;

  @override
  ConsumerState<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends ConsumerState<ProgramsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.initialCreateArgs?['openCreate'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openCreateDialog(widget.initialCreateArgs);
      });
    }
  }

  Future<void> _openCreateDialog([Map<String, dynamic>? args]) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _CreateProgramSheet(scheduleArgs: args),
    );
  }

  Future<void> _openMaterialsSheet(Program program) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ProgramMaterialsSheet(program: program),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);
    final service = ref.watch(programServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Programs'),
        actions: [
          FilledButton.icon(
            onPressed: _openCreateDialog,
            icon: const Icon(Icons.add_rounded),
            label: const Text('New'),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: StreamBuilder<List<Program>>(
        stream: (db.select(db.programs)
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .watch(),
        builder: (context, snap) {
          final programs = snap.data ?? const [];
          if (programs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.playlist_play_rounded,
                      size: 64,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No programs yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Paste a YouTube playlist or video URLs to start your first daily streak.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _openCreateDialog,
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Create Program'),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: programs.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, idx) {
              final p = programs[idx];
              final isActive = p.status == 'active';
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              p.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          Chip(
                            label: Text(
                              p.isDemo
                                  ? 'Demo'
                                  : isActive
                                      ? 'Active'
                                      : p.status,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Quiz: ${p.quizLanguage} · Mode: ${p.preferredMode}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (!isActive)
                            FilledButton.tonal(
                              onPressed: () async {
                                await service.switchProgram(p.id);
                                if (context.mounted) context.go('/today');
                              },
                              child: const Text('Switch to This'),
                            ),
                          OutlinedButton.icon(
                            onPressed: () => _openMaterialsSheet(p),
                            icon: const Icon(Icons.picture_as_pdf_outlined,
                                size: 18),
                            label: const Text('PDFs & Sources'),
                          ),
                          IconButton(
                            tooltip: 'Delete program',
                            icon: const Icon(Icons.delete_outline_rounded),
                            onPressed: () async {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Delete Program?'),
                                  content: Text(
                                    'Delete "${p.name}" and its local lessons, PDFs, and notes?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, false),
                                      child: const Text('Cancel'),
                                    ),
                                    FilledButton(
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: const Text('Delete'),
                                    ),
                                  ],
                                ),
                              );
                              if (ok == true) {
                                await service.deleteProgram(p.id);
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _CreateProgramSheet extends ConsumerStatefulWidget {
  const _CreateProgramSheet({this.scheduleArgs});
  final Map<String, dynamic>? scheduleArgs;

  @override
  ConsumerState<_CreateProgramSheet> createState() =>
      _CreateProgramSheetState();
}

class _CreateProgramSheetState extends ConsumerState<_CreateProgramSheet> {
  final _urlController = TextEditingController();
  final _nameController = TextEditingController();
  String _quizLanguage = 'auto';
  String _preferredMode = 'listen';
  bool _fetching = false;
  bool _creating = false;
  List<VideoPreview> _items = [];
  List<SkippedVideoNotice> _skipped = [];
  String? _error;

  @override
  void dispose() {
    _urlController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _fetchVideos() async {
    final raw = _urlController.text.trim();
    if (raw.isEmpty) return;
    setState(() {
      _fetching = true;
      _error = null;
      _skipped = [];
    });
    try {
      final meta = ref.read(youtubeMetadataSourceProvider);
      final lines = raw
          .split(RegExp(r'[\n,\s]+'))
          .where((s) => s.trim().isNotEmpty)
          .toList();
      final ResolvedVideoList res;
      if (lines.length == 1 && YouTubeUrlParser.isPlaylistUrl(lines.first)) {
        res = await meta.resolvePlaylistUrl(lines.first);
      } else {
        res = await meta.resolveVideoUrls(lines);
      }
      setState(() {
        _items = [...res.items];
        _skipped = res.skipped;
        if (_nameController.text.isEmpty && _items.isNotEmpty) {
          _nameController.text = _items.first.title;
        }
      });
    } catch (e) {
      setState(() => _error = 'Failed to load YouTube links: $e');
    } finally {
      if (mounted) setState(() => _fetching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Program'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _urlController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'YouTube Playlist URL or Video URLs (one per line)',
              hintText: 'https://www.youtube.com/playlist?list=...',
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: _fetching ? null : _fetchVideos,
            icon: _fetching
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.search_rounded),
            label: const Text('Preview Videos'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
          if (_skipped.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Skipped (${_skipped.length}):',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    for (final s in _skipped)
                      Text('• ${s.input}: ${s.reason}',
                          style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          ],
          if (_items.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Videos (${_items.length}) — drag to reorder',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _items.length,
              onReorderItem: (oldIdx, newIdx) {
                setState(() {
                  final item = _items.removeAt(oldIdx);
                  _items.insert(newIdx, item);
                });
              },
              itemBuilder: (context, idx) {
                final v = _items[idx];
                final mins = (v.durationSec / 60).ceil();
                return ListTile(
                  key: ValueKey(v.youtubeVideoId + idx.toString()),
                  leading: v.thumbnailUrl.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: v.thumbnailUrl,
                          width: 56,
                          height: 40,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.ondemand_video),
                  title: Text(v.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text('$mins min'),
                  trailing: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => setState(() => _items.removeAt(idx)),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Program Name'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _quizLanguage,
              decoration: const InputDecoration(labelText: 'Quiz Language'),
              items: const [
                DropdownMenuItem(value: 'auto', child: Text('Auto (same as video)')),
                DropdownMenuItem(value: 'English', child: Text('English')),
                DropdownMenuItem(value: 'Indonesian', child: Text('Indonesian')),
                DropdownMenuItem(value: 'Arabic', child: Text('Arabic')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _quizLanguage = v);
              },
            ),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'listen', label: Text('Listen (Audio)')),
                ButtonSegment(value: 'watch', label: Text('Watch (IFrame)')),
              ],
              selected: {_preferredMode},
              onSelectionChanged: (s) => setState(() => _preferredMode = s.first),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _creating
                  ? null
                  : () async {
                      if (_nameController.text.trim().isEmpty) return;
                      setState(() => _creating = true);
                      await ref.read(programServiceProvider).createProgram(
                            name: _nameController.text,
                            quizLanguage: _quizLanguage,
                            preferredMode: _preferredMode,
                            videos: _items,
                            windowStartMin:
                                widget.scheduleArgs?['windowStartMin'] as int?,
                            windowEndMin:
                                widget.scheduleArgs?['windowEndMin'] as int?,
                            holidayWeekday:
                                widget.scheduleArgs?['holidayWeekday'] as int?,
                            quizWeekday:
                                widget.scheduleArgs?['quizWeekday'] as int?,
                          );
                      if (context.mounted) {
                        Navigator.pop(context);
                        context.go('/today');
                      }
                    },
              child: const Text('Prepare Lessons'),
            ),
          ],
        ],
      ),
    );
  }
}

class _ProgramMaterialsSheet extends ConsumerStatefulWidget {
  const _ProgramMaterialsSheet({required this.program});
  final Program program;

  @override
  ConsumerState<_ProgramMaterialsSheet> createState() =>
      _ProgramMaterialsSheetState();
}

class _ProgramMaterialsSheetState
    extends ConsumerState<_ProgramMaterialsSheet> {
  final _driveController = TextEditingController();
  bool _busy = false;
  String? _statusMsg;

  @override
  void dispose() {
    _driveController.dispose();
    super.dispose();
  }

  Future<void> _pickLocalEbook() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (files.isEmpty || files.single.path == null) return;
    setState(() {
      _busy = true;
      _statusMsg = 'Importing ebook...';
    });
    try {
      await ref.read(programServiceProvider).importLocalEbook(
            programId: widget.program.id,
            sourcePath: files.single.path!,
            title: files.single.name,
          );
      await ref.read(programServiceProvider).autoMatchDocuments(widget.program.id);
      if (mounted) setState(() => _statusMsg = 'Ebook imported & matched!');
    } catch (e) {
      if (mounted) setState(() => _statusMsg = 'Error: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importDrive({required String docRole}) async {
    final urls = _driveController.text
        .split(RegExp(r'[\n,\s]+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (urls.isEmpty) return;
    setState(() {
      _busy = true;
      _statusMsg = 'Downloading from Google Drive & matching...';
    });
    try {
      await ref.read(programServiceProvider).importGoogleDriveUrls(
            programId: widget.program.id,
            docRole: docRole,
            urls: urls,
          );
      await ref.read(programServiceProvider).autoMatchDocuments(widget.program.id);
      _driveController.clear();
      if (mounted) setState(() => _statusMsg = 'Drive PDFs imported & matched!');
    } catch (e) {
      if (mounted) setState(() => _statusMsg = '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.program.name} — Materials'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('PDF Ebook & Google Drive Serialized PDFs',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonalIcon(
                onPressed: _busy ? null : _pickLocalEbook,
                icon: const Icon(Icons.upload_file_rounded),
                label: const Text('Import 1 Local PDF Ebook'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _driveController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Public Google Drive PDF / Folder URL(s)',
              hintText: 'https://drive.google.com/file/d/... or /drive/folders/...',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed:
                      _busy ? null : () => _importDrive(docRole: 'ebook'),
                  child: const Text('Import as 1 Ebook'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed:
                      _busy ? null : () => _importDrive(docRole: 'serialized'),
                  child: const Text('Import Serialized PDFs'),
                ),
              ),
            ],
          ),
          if (_statusMsg != null) ...[
            const SizedBox(height: 8),
            Text(_statusMsg!, style: Theme.of(context).textTheme.bodySmall),
          ],
          const SizedBox(height: 16),
          StreamBuilder<List<ProgramDocument>>(
            stream: (db.select(db.programDocuments)
                  ..where((t) => t.programId.equals(widget.program.id)))
                .watch(),
            builder: (context, snap) {
              final docs = snap.data ?? const [];
              if (docs.isEmpty) {
                return const Text('No PDFs attached yet.');
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Attached PDFs (${docs.length})',
                      style: Theme.of(context).textTheme.titleSmall),
                  for (final d in docs)
                    ListTile(
                      leading: const Icon(Icons.picture_as_pdf_rounded),
                      title: Text(d.title),
                      subtitle: Text('${d.docRole} · ${d.pageCount} pages'),
                    ),
                ],
              );
            },
          ),
          const Divider(height: 28),
          Text('Sources & Chunks', style: Theme.of(context).textTheme.titleSmall),
          StreamBuilder<List<Source>>(
            stream: (db.select(db.sources)
                  ..where((t) => t.programId.equals(widget.program.id)))
                .watch(),
            builder: (context, snap) {
              final sources = snap.data ?? const [];
              return Column(
                children: [
                  for (final s in sources)
                    ListTile(
                      title: Text(s.title),
                      subtitle: Text('Status: ${s.status}'),
                      trailing: s.status == 'needsManualTranscript'
                          ? TextButton(
                              onPressed: () => showManualTranscriptSheet(
                                context,
                                sourceId: s.id,
                              ),
                              child: const Text('Paste Transcript'),
                            )
                          : null,
                    ),
                ],
              );
            },
          ),
          StreamBuilder<List<Chunk>>(
            stream: (db.select(db.chunks)
                  ..where((t) => t.programId.equals(widget.program.id))
                  ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
                .watch(),
            builder: (context, snap) {
              final chunks = snap.data ?? const [];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final c in chunks)
                    ListTile(
                      dense: true,
                      title: Text(c.title),
                      subtitle: Text(
                        '${(c.startSec ~/ 60)}m–${(c.endSec ~/ 60)}m',
                      ),
                      trailing: IconButton(
                        tooltip: 'Edit PDF link',
                        icon: const Icon(Icons.link_rounded),
                        onPressed: () => _editChunkPdfLink(context, c),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _editChunkPdfLink(BuildContext context, Chunk chunk) async {
    final db = ref.read(appDatabaseProvider);
    final docs = await (db.select(db.programDocuments)
          ..where((t) => t.programId.equals(widget.program.id)))
        .get();
    if (docs.isEmpty || !context.mounted) return;

    int selectedDocId = docs.first.id;
    final startCtrl = TextEditingController(text: '1');
    final endCtrl = TextEditingController(text: '${docs.first.pageCount}');

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDlg) => AlertDialog(
          title: Text('Link PDF to "${chunk.title}"'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                initialValue: selectedDocId,
                isExpanded: true,
                items: [
                  for (final d in docs)
                    DropdownMenuItem(value: d.id, child: Text(d.title)),
                ],
                onChanged: (v) {
                  if (v != null) setStateDlg(() => selectedDocId = v);
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: startCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Start page'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: endCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'End page'),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                await ref.read(pdfChunkMatcherProvider).setManualLink(
                      chunkId: chunk.id,
                      documentId: selectedDocId,
                      startPage: int.tryParse(startCtrl.text) ?? 1,
                      endPage: int.tryParse(endCtrl.text),
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
