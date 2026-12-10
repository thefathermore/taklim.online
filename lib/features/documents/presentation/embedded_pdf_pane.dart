import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';

import '../../../core/db/app_database.dart';

class LinkedChunkPdf {
  const LinkedChunkPdf({
    required this.document,
    required this.link,
  });

  final ProgramDocument document;
  final ChunkDocumentLink link;
}

class EmbeddedPdfPane extends StatefulWidget {
  const EmbeddedPdfPane({
    super.key,
    required this.linkedPdfs,
    required this.splitViewOpen,
    required this.onToggleSplitView,
    this.onManageDocuments,
  });

  final List<LinkedChunkPdf> linkedPdfs;
  final bool splitViewOpen;
  final VoidCallback onToggleSplitView;
  final VoidCallback? onManageDocuments;

  @override
  State<EmbeddedPdfPane> createState() => _EmbeddedPdfPaneState();
}

class _EmbeddedPdfPaneState extends State<EmbeddedPdfPane> {
  final PdfViewerController _controller = PdfViewerController();
  int _selectedIdx = 0;
  int _currentPage = 1;

  LinkedChunkPdf? get _active =>
      widget.linkedPdfs.isEmpty ? null : widget.linkedPdfs[_selectedIdx];

  @override
  void didUpdateWidget(covariant EmbeddedPdfPane oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_selectedIdx >= widget.linkedPdfs.length) {
      _selectedIdx = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final active = _active;
    if (active == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.picture_as_pdf_outlined,
                size: 56,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text(
                'No PDF matched to this lesson yet',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Attach a PDF ebook or serialized Google Drive PDFs in Programs to read alongside this lesson.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
              if (widget.onManageDocuments != null) ...[
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: widget.onManageDocuments,
                  icon: const Icon(Icons.attach_file),
                  label: const Text('Manage Program PDFs'),
                ),
              ],
            ],
          ),
        ),
      );
    }

    final fileExists = File(active.document.localPath).existsSync();
    final startPage = active.link.startPage ?? 1;
    final endPage = active.link.endPage;
    final rangeLabel = endPage != null && endPage > startPage
        ? 'Pages $startPage–$endPage'
        : 'Page $startPage';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              if (widget.linkedPdfs.length > 1)
                Expanded(
                  child: DropdownButton<int>(
                    value: _selectedIdx,
                    isExpanded: true,
                    underline: const SizedBox.shrink(),
                    items: [
                      for (var i = 0; i < widget.linkedPdfs.length; i++)
                        DropdownMenuItem(
                          value: i,
                          child: Text(
                            widget.linkedPdfs[i].document.title,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (idx) {
                      if (idx != null) {
                        setState(() => _selectedIdx = idx);
                      }
                    },
                  ),
                )
              else
                Expanded(
                  child: Text(
                    active.document.title,
                    style: Theme.of(context).textTheme.labelLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              const SizedBox(width: 8),
              ActionChip(
                label: Text(rangeLabel),
                tooltip: 'Jump to matched start page',
                onPressed: () {
                  if (_controller.isReady) {
                    _controller.goToPage(pageNumber: startPage);
                  }
                },
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: widget.splitViewOpen
                    ? 'Close split notes'
                    : 'Open notes split view',
                icon: Icon(
                  widget.splitViewOpen
                      ? Icons.splitscreen_rounded
                      : Icons.edit_note_rounded,
                ),
                onPressed: widget.onToggleSplitView,
              ),
            ],
          ),
        ),
        Expanded(
          child: fileExists
              ? Stack(
                  children: [
                    PdfViewer.file(
                      active.document.localPath,
                      controller: _controller,
                      params: PdfViewerParams(
                        onViewerReady: (document, controller) {
                          final target =
                              startPage.clamp(1, document.pages.length);
                          controller.goToPage(pageNumber: target);
                        },
                        onPageChanged: (pageNumber) {
                          if (pageNumber != null && mounted) {
                            setState(() => _currentPage = pageNumber);
                          }
                        },
                      ),
                    ),
                    Positioned(
                      right: 12,
                      bottom: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'p. $_currentPage',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : const Center(
                  child: Text('Cached PDF file is missing on device.'),
                ),
        ),
      ],
    );
  }
}
