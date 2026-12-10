import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../ingestion/application/ingestion_queue_service.dart';

Future<void> showManualTranscriptSheet(
  BuildContext context, {
  required int sourceId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => _ManualTranscriptSheet(sourceId: sourceId),
  );
}

class _ManualTranscriptSheet extends ConsumerStatefulWidget {
  const _ManualTranscriptSheet({required this.sourceId});
  final int sourceId;

  @override
  ConsumerState<_ManualTranscriptSheet> createState() =>
      _ManualTranscriptSheetState();
}

class _ManualTranscriptSheetState
    extends ConsumerState<_ManualTranscriptSheet> {
  final _controller = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Paste Video Transcript',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'This video is private or has no captions. Paste its transcript below (timestamps optional) or skip this video.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: '[00:00] Paste transcript text here...',
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              OutlinedButton(
                onPressed: _submitting
                    ? null
                    : () async {
                        setState(() => _submitting = true);
                        await ref
                            .read(ingestionQueueServiceProvider)
                            .skipSource(widget.sourceId);
                        if (context.mounted) Navigator.pop(context);
                      },
                child: const Text('Skip Video'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _submitting
                      ? null
                      : () async {
                          final text = _controller.text.trim();
                          if (text.isEmpty) return;
                          setState(() => _submitting = true);
                          await ref
                              .read(ingestionQueueServiceProvider)
                              .submitManualTranscript(
                                sourceId: widget.sourceId,
                                transcript: text,
                              );
                          if (context.mounted) Navigator.pop(context);
                        },
                  child: _submitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Generate Lessons'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
