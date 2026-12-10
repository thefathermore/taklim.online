import 'package:material_ui/material_ui.dart';

class StreakFlameWidget extends StatefulWidget {
  const StreakFlameWidget({
    super.key,
    required this.streak,
    required this.isLit,
  });

  final int streak;
  final bool isLit;

  @override
  State<StreakFlameWidget> createState() => _StreakFlameWidgetState();
}

class _StreakFlameWidgetState extends State<StreakFlameWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.96, end: 1.06).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final flameColor = widget.isLit
        ? cs.primary
        : cs.onSurfaceVariant.withValues(alpha: 0.45);

    return Semantics(
      label: '${widget.streak}-day learning streak',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, child) {
              return Transform.scale(
                scale: widget.isLit ? _pulse.value : 1.0,
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: flameColor.withValues(alpha: 0.14),
                  ),
                  child: Icon(
                    Icons.local_fire_department_rounded,
                    size: 62,
                    color: flameColor,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            '${widget.streak}',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onSurface,
                ),
          ),
          Text(
            widget.streak == 1 ? 'day streak' : 'day streak',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}
