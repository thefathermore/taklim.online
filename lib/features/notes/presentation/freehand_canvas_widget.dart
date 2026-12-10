import 'package:material_ui/material_ui.dart';
import 'package:perfect_freehand/perfect_freehand.dart';

import '../data/lesson_note_repository.dart';

class FreehandCanvasWidget extends StatefulWidget {
  const FreehandCanvasWidget({
    super.key,
    required this.initialData,
    required this.onChanged,
  });

  final FreehandDrawingData initialData;
  final Future<void> Function(FreehandDrawingData data) onChanged;

  @override
  State<FreehandCanvasWidget> createState() => _FreehandCanvasWidgetState();
}

class _FreehandCanvasWidgetState extends State<FreehandCanvasWidget> {
  static const List<Color> _palette = [
    Color(0xFFF59E0B), // Amber flame
    Color(0xFFFFFFFF), // White (dark mode) / Ink
    Color(0xFF1E293B), // Slate ink
    Color(0xFF34D399), // Sage green
    Color(0xFF60A5FA), // Sky blue
  ];

  late List<FreehandStroke> _strokes;
  final List<FreehandStroke> _redoStack = [];
  late bool _linedPaper;

  List<List<double>> _activePoints = [];
  Color _selectedColor = _palette[0];
  double _strokeSize = 4.0;
  bool _isHighlighter = false;
  bool _isEraser = false;

  @override
  void initState() {
    super.initState();
    _strokes = [...widget.initialData.strokes];
    _linedPaper = widget.initialData.linedPaper;
  }

  void _notify() {
    widget.onChanged(
      FreehandDrawingData(strokes: _strokes, linedPaper: _linedPaper),
    );
  }

  void _handlePanStart(DragStartDetails details) {
    final pos = details.localPosition;
    if (_isEraser) {
      _eraseNear(pos);
      return;
    }
    setState(() {
      _activePoints = [
        [pos.dx, pos.dy],
      ];
    });
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    final pos = details.localPosition;
    if (_isEraser) {
      _eraseNear(pos);
      return;
    }
    setState(() {
      _activePoints = [
        ..._activePoints,
        [pos.dx, pos.dy],
      ];
    });
  }

  void _handlePanEnd(DragEndDetails details) {
    if (_isEraser || _activePoints.isEmpty) return;
    setState(() {
      _strokes.add(
        FreehandStroke(
          points: _activePoints,
          colorValue: _selectedColor.toARGB32(),
          size: _isHighlighter ? _strokeSize * 3.2 : _strokeSize,
          isHighlighter: _isHighlighter,
        ),
      );
      _activePoints = [];
      _redoStack.clear();
    });
    _notify();
  }

  void _eraseNear(Offset pos) {
    const threshold = 22.0;
    final before = _strokes.length;
    setState(() {
      _strokes.removeWhere((s) {
        return s.points.any(
          (pt) => (Offset(pt[0], pt[1]) - pos).distance <= threshold,
        );
      });
    });
    if (_strokes.length != before) {
      _notify();
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeStroke = _activePoints.isNotEmpty
        ? FreehandStroke(
            points: _activePoints,
            colorValue: _selectedColor.toARGB32(),
            size: _isHighlighter ? _strokeSize * 3.2 : _strokeSize,
            isHighlighter: _isHighlighter,
          )
        : null;

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                tooltip: 'Pen',
                isSelected: !_isHighlighter && !_isEraser,
                icon: const Icon(Icons.edit_rounded),
                onPressed: () => setState(() {
                  _isHighlighter = false;
                  _isEraser = false;
                }),
              ),
              IconButton(
                tooltip: 'Highlighter',
                isSelected: _isHighlighter && !_isEraser,
                icon: const Icon(Icons.highlight_rounded),
                onPressed: () => setState(() {
                  _isHighlighter = true;
                  _isEraser = false;
                }),
              ),
              IconButton(
                tooltip: 'Eraser',
                isSelected: _isEraser,
                icon: const Icon(Icons.cleaning_services_outlined),
                onPressed: () => setState(() => _isEraser = true),
              ),
              const SizedBox(width: 6),
              for (final color in _palette)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: InkWell(
                    onTap: () => setState(() {
                      _selectedColor = color;
                      _isEraser = false;
                    }),
                    customBorder: const CircleBorder(),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _selectedColor == color
                              ? Theme.of(context).colorScheme.onSurface
                              : Colors.grey.shade500,
                          width: _selectedColor == color ? 2.5 : 1,
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('S'),
                selected: _strokeSize == 2.5,
                onSelected: (_) => setState(() => _strokeSize = 2.5),
              ),
              const SizedBox(width: 4),
              ChoiceChip(
                label: const Text('M'),
                selected: _strokeSize == 4.0,
                onSelected: (_) => setState(() => _strokeSize = 4.0),
              ),
              const SizedBox(width: 4),
              ChoiceChip(
                label: const Text('L'),
                selected: _strokeSize == 7.0,
                onSelected: (_) => setState(() => _strokeSize = 7.0),
              ),
              IconButton(
                tooltip: 'Undo',
                icon: const Icon(Icons.undo_rounded),
                onPressed: _strokes.isEmpty
                    ? null
                    : () {
                        setState(() => _redoStack.add(_strokes.removeLast()));
                        _notify();
                      },
              ),
              IconButton(
                tooltip: 'Redo',
                icon: const Icon(Icons.redo_rounded),
                onPressed: _redoStack.isEmpty
                    ? null
                    : () {
                        setState(() => _strokes.add(_redoStack.removeLast()));
                        _notify();
                      },
              ),
              IconButton(
                tooltip: _linedPaper ? 'Blank paper' : 'Lined paper',
                icon: Icon(
                  _linedPaper
                      ? Icons.format_align_justify_rounded
                      : Icons.crop_square_rounded,
                ),
                onPressed: () {
                  setState(() => _linedPaper = !_linedPaper);
                  _notify();
                },
              ),
              IconButton(
                tooltip: 'Clear canvas',
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: _strokes.isEmpty
                    ? null
                    : () {
                        setState(() {
                          _redoStack.addAll(_strokes);
                          _strokes.clear();
                        });
                        _notify();
                      },
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ClipRect(
            child: GestureDetector(
              onPanStart: _handlePanStart,
              onPanUpdate: _handlePanUpdate,
              onPanEnd: _handlePanEnd,
              child: CustomPaint(
                painter: _FreehandPainter(
                  strokes: _strokes,
                  activeStroke: activeStroke,
                  linedPaper: _linedPaper,
                  lineColor: Theme.of(context)
                      .colorScheme
                      .outlineVariant
                      .withValues(alpha: 0.4),
                ),
                size: Size.infinite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FreehandPainter extends CustomPainter {
  _FreehandPainter({
    required this.strokes,
    required this.activeStroke,
    required this.linedPaper,
    required this.lineColor,
  });

  final List<FreehandStroke> strokes;
  final FreehandStroke? activeStroke;
  final bool linedPaper;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (linedPaper) {
      final linePaint = Paint()
        ..color = lineColor
        ..strokeWidth = 1;
      for (double y = 32; y < size.height; y += 32) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
      }
    }

    for (final stroke in strokes) {
      _drawStroke(canvas, stroke);
    }
    if (activeStroke != null) {
      _drawStroke(canvas, activeStroke!);
    }
  }

  void _drawStroke(Canvas canvas, FreehandStroke stroke) {
    if (stroke.points.isEmpty) return;
    final vectors = stroke.points.map((p) => PointVector(p[0], p[1])).toList();
    final outline = getStroke(
      vectors,
      options: StrokeOptions(
        size: stroke.size,
        thinning: stroke.isHighlighter ? 0.0 : 0.45,
        smoothing: 0.55,
        streamline: 0.5,
      ),
    );
    if (outline.isEmpty) return;

    final path = Path()..moveTo(outline.first.dx, outline.first.dy);
    for (var i = 1; i < outline.length - 1; i++) {
      final p0 = outline[i];
      final p1 = outline[i + 1];
      path.quadraticBezierTo(p0.dx, p0.dy, (p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
    }
    path.close();

    final color = Color(stroke.colorValue);
    final paint = Paint()
      ..color = stroke.isHighlighter ? color.withValues(alpha: 0.35) : color
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _FreehandPainter oldDelegate) => true;
}
