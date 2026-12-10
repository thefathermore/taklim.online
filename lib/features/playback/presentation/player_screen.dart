import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../core/db/app_database.dart';
import '../../documents/presentation/embedded_pdf_pane.dart';
import '../../notes/presentation/notes_workspace.dart';
import '../application/player_coordinator.dart';
import '../data/lesson_player.dart';
import '../data/watch_lesson_player.dart';

class PlayerScreen extends ConsumerStatefulWidget {
  const PlayerScreen({
    super.key,
    required this.programId,
    required this.chunkId,
    required this.dateYmd,
    this.isLibrary = false,
  });

  final int programId;
  final int chunkId;
  final String dateYmd;
  final bool isLibrary;

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _splitViewOpen = false;
  bool _loaded = false;
  Chunk? _chunk;
  Source? _source;
  List<LinkedChunkPdf> _linkedPdfs = const [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _initDataAndLoad();
  }

  Future<void> _initDataAndLoad() async {
    final db = ref.read(appDatabaseProvider);
    final chunk = await (db.select(db.chunks)
          ..where((t) => t.id.equals(widget.chunkId)))
        .getSingleOrNull();
    if (chunk == null) return;

    final source = await (db.select(db.sources)
          ..where((t) => t.id.equals(chunk.sourceId)))
        .getSingleOrNull();

    final links = await (db.select(db.chunkDocumentLinks)
          ..where((t) => t.chunkId.equals(chunk.id)))
        .get();
    final linked = <LinkedChunkPdf>[];
    for (final link in links) {
      final doc = await (db.select(db.programDocuments)
            ..where((t) => t.id.equals(link.documentId)))
          .getSingleOrNull();
      if (doc != null) {
        linked.add(LinkedChunkPdf(document: doc, link: link));
      }
    }

    if (mounted) {
      setState(() {
        _chunk = chunk;
        _source = source;
        _linkedPdfs = linked;
      });
    }

    if (!_loaded) {
      _loaded = true;
      await ref.read(playerCoordinatorProvider).loadChunk(
            programId: widget.programId,
            chunkId: widget.chunkId,
            dateYmd: widget.dateYmd,
            isLibraryPlayback: widget.isLibrary,
          );
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _fmtSec(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final coordinator = ref.watch(playerCoordinatorProvider);

    return StreamBuilder<PlaybackSnapshot>(
      stream: coordinator.snapshotStream,
      initialData: coordinator.currentSnapshot,
      builder: (context, snapshot) {
        final snap = snapshot.data ?? coordinator.currentSnapshot;
        final isCompactTop = _tabController.index != 0;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              _chunk?.title ?? 'Lesson',
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              if (snap.mode != PlaybackMode.externalYoutube)
                TextButton(
                  onPressed: () {
                    final target = snap.mode == PlaybackMode.listen
                        ? PlaybackMode.watch
                        : PlaybackMode.listen;
                    coordinator.switchMode(target);
                  },
                  child: Text(
                    snap.mode == PlaybackMode.listen
                        ? 'Watch instead'
                        : 'Listen instead',
                  ),
                ),
            ],
            bottom: TabBar(
              controller: _tabController,
              tabs: [
                const Tab(icon: Icon(Icons.headphones_rounded), text: 'Player'),
                Tab(
                  icon: Badge(
                    isLabelVisible: _linkedPdfs.isNotEmpty,
                    label: Text('${_linkedPdfs.length}'),
                    child: const Icon(Icons.picture_as_pdf_rounded),
                  ),
                  text: 'PDF',
                ),
                const Tab(icon: Icon(Icons.edit_note_rounded), text: 'Notes'),
              ],
            ),
          ),
          body: Column(
            children: [
              if (isCompactTop) _buildCompactBar(context, coordinator, snap),
              if (snap.state == LessonPlaybackState.completed &&
                  !widget.isLibrary)
                _buildQuizReadyBanner(context),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPlayerTab(context, coordinator, snap),
                    _buildPdfTab(context),
                    NotesWorkspace(
                      chunkId: widget.chunkId,
                      programId: widget.programId,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuizReadyBanner(BuildContext context) {
    return MaterialBanner(
      backgroundColor:
          Theme.of(context).colorScheme.primary.withValues(alpha: 0.14),
      content: const Text('Lesson finished — answer your 2 questions!'),
      actions: [
        FilledButton(
          onPressed: () {
            context.pushReplacement(
              '/quiz',
              extra: {
                'programId': widget.programId,
                'dateYmd': widget.dateYmd,
                'isWeekly': false,
                'chunkId': widget.chunkId,
              },
            );
          },
          child: const Text('Start Quiz'),
        ),
      ],
    );
  }

  Widget _buildCompactBar(
    BuildContext context,
    PlayerCoordinator coordinator,
    PlaybackSnapshot snap,
  ) {
    final isPlaying = snap.state == LessonPlaybackState.playing;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Row(
        children: [
          IconButton(
            tooltip: isPlaying ? 'Pause' : 'Play',
            icon: Icon(
              isPlaying
                  ? Icons.pause_circle_filled_rounded
                  : Icons.play_circle_filled_rounded,
            ),
            onPressed: () =>
                isPlaying ? coordinator.pause() : coordinator.play(),
          ),
          IconButton(
            tooltip: 'Back 15s',
            icon: const Icon(Icons.replay_10_rounded),
            onPressed: () => coordinator.seekRelative(-15),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: snap.durationSec > 0
                  ? (snap.positionInChunkSec / snap.durationSec).clamp(0.0, 1.0)
                  : 0.0,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${_fmtSec(snap.positionInChunkSec)} / ${_fmtSec(snap.durationSec)}',
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerTab(
    BuildContext context,
    PlayerCoordinator coordinator,
    PlaybackSnapshot snap,
  ) {
    if (snap.mode == PlaybackMode.externalYoutube) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.open_in_new_rounded, size: 56),
            const SizedBox(height: 16),
            Text(
              "Can't play here",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Open this lesson directly in the YouTube app at the exact timestamp, then return and tap "I finished".',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: coordinator.openExternalYouTube,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Open in YouTube'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: snap.externalOpened
                  ? coordinator.markExternalFinished
                  : null,
              child: const Text('I finished'),
            ),
          ],
        ),
      );
    }

    if (snap.mode == PlaybackMode.watch) {
      final activePlayer = coordinator.activePlayer;
      final ytController = activePlayer is WatchLessonPlayer
          ? activePlayer.youtubeController
          : null;
      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (snap.pausedByBackground)
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: ListTile(
                  leading: const Icon(Icons.pause_circle_outline),
                  title: const Text('Paused — tap to resume'),
                  onTap: coordinator.play,
                ),
              ),
            const SizedBox(height: 8),
            if (ytController != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: YoutubePlayer(
                  controller: ytController,
                  aspectRatio: 16 / 9,
                ),
              )
            else
              const AspectRatio(
                aspectRatio: 16 / 9,
                child: Center(child: CircularProgressIndicator()),
              ),
            const SizedBox(height: 16),
            Text(
              _chunk?.title ?? '',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '${_fmtSec(snap.positionInChunkSec)} / ${_fmtSec(snap.durationSec)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    // Mode 1: Listen
    final isPlaying = snap.state == LessonPlaybackState.playing;
    final isLoading = snap.state == LessonPlaybackState.loading;
    final thumbUrl = _source?.thumbnailUrl ?? '';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: thumbUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: thumbUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => _thumbPlaceholder(context),
                  )
                : _thumbPlaceholder(context),
          ),
          const SizedBox(height: 24),
          Text(
            _chunk?.title ?? '',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            _source?.title ?? '',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Slider(
            value: snap.positionInChunkSec
                .toDouble()
                .clamp(0, snap.durationSec.toDouble()),
            max: snap.durationSec.toDouble().clamp(1, double.infinity),
            onChanged: (v) => coordinator.seekTo(v.round()),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_fmtSec(snap.positionInChunkSec)),
              Text(_fmtSec(snap.durationSec)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                iconSize: 36,
                tooltip: 'Back 15 seconds',
                icon: const Icon(Icons.replay_10_rounded),
                onPressed: () => coordinator.seekRelative(-15),
              ),
              const SizedBox(width: 20),
              if (isLoading)
                const SizedBox(
                  width: 64,
                  height: 64,
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                IconButton.filled(
                  iconSize: 44,
                  style: IconButton.styleFrom(
                    minimumSize: const Size(72, 72),
                  ),
                  tooltip: isPlaying ? 'Pause' : 'Play',
                  icon: Icon(
                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  ),
                  onPressed: () =>
                      isPlaying ? coordinator.pause() : coordinator.play(),
                ),
              const SizedBox(width: 20),
              IconButton(
                iconSize: 36,
                tooltip: 'Forward 15 seconds',
                icon: const Icon(Icons.forward_10_rounded),
                onPressed: () => coordinator.seekRelative(15),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            children: [
              for (final spd in [0.75, 1.0, 1.25, 1.5, 1.75, 2.0])
                ChoiceChip(
                  label: Text('${spd}x'),
                  selected: (snap.speed - spd).abs() < 0.05,
                  onSelected: (_) => coordinator.setSpeed(spd),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _thumbPlaceholder(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Icon(
        Icons.headphones_rounded,
        size: 64,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  Widget _buildPdfTab(BuildContext context) {
    return Stack(
      children: [
        EmbeddedPdfPane(
          linkedPdfs: _linkedPdfs,
          splitViewOpen: _splitViewOpen,
          onToggleSplitView: () {
            setState(() => _splitViewOpen = !_splitViewOpen);
          },
          onManageDocuments: () => context.go('/programs'),
        ),
        if (_splitViewOpen)
          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.25,
            maxChildSize: 0.85,
            builder: (context, _) {
              return Material(
                elevation: 10,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                color: Theme.of(context).colorScheme.surface,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8, right: 8, left: 16),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 4,
                            decoration: BoxDecoration(
                              color:
                                  Theme.of(context).colorScheme.outlineVariant,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'Close notes',
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () =>
                                setState(() => _splitViewOpen = false),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: NotesWorkspace(
                        chunkId: widget.chunkId,
                        programId: widget.programId,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}
