import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mapBg,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double mapHeight = constraints.maxHeight * 0.56;
          return Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: mapHeight,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: CustomPaint(painter: _MapPainter()),
                    ),
                    Positioned(
                      left: 20,
                      top: 230,
                      child: Text(
                        'El Nasr St',
                        style: AppText.small.copyWith(
                          fontSize: 12,
                          color: AppColors.ink.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 20,
                      top: 320,
                      child: Text(
                        'Road 9',
                        style: AppText.small.copyWith(
                          fontSize: 12,
                          color: AppColors.ink.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: _ArrivalCard(),
                  ),
                ),
              ),
              Positioned(
                top: mapHeight - 12,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppRadius.sheet),
                      topRight: Radius.circular(AppRadius.sheet),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Container(
                              width: 40,
                              height: 4,
                              decoration: BoxDecoration(
                                color: AppColors.border,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const _CourierRow(),
                          const SizedBox(height: 20),
                          const Divider(color: AppColors.border, height: 1),
                          const SizedBox(height: 16),
                          Column(
                            children: [
                              for (int i = 0; i < orderSteps.length; i++) ...[
                                _TimelineStep(step: orderSteps[i], last: i == orderSteps.length - 1),
                                if (i < orderSteps.length - 1) const SizedBox(height: 12),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ArrivalCard extends StatelessWidget {
  const _ArrivalCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: const [AppShadows.card],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ORDER #4821 · ON THE WAY',
            style: AppText.label.copyWith(fontSize: 11, letterSpacing: 1),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Arriving in ',
                  style: AppText.h2.copyWith(fontSize: 24),
                ),
                TextSpan(
                  text: '12 min',
                  style: AppText.h2.copyWith(fontSize: 24, color: AppColors.orange),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 6,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.field,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: 0.62,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Preparing',
                  style: AppText.small.copyWith(fontSize: 11),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Text(
                  'Picked up',
                  style: AppText.small.copyWith(fontSize: 11),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Text(
                  'At your door',
                  style: AppText.small.copyWith(fontSize: 11),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CourierRow extends StatelessWidget {
  const _CourierRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppGradients.avatar,
          ),
          child: Center(
            child: Text(
              'OH',
              style: AppText.title.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Omar H.',
                style: AppText.title.copyWith(fontSize: 17),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              const Text(
                'Honda · 4821 · ★ 4.9',
                style: AppText.small,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        const _RoundAction(icon: Icons.call_rounded, color: AppColors.field, iconColor: AppColors.ink),
        const SizedBox(width: 8),
        const _RoundAction(icon: Icons.chat_bubble_rounded, color: AppColors.orange, iconColor: Colors.white),
      ],
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.icon,
    required this.color,
    required this.iconColor,
  });

  final IconData icon;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, size: 20, color: iconColor),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({required this.step, required this.last});

  final OrderStep step;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 20,
          child: Column(
            children: [
              _StepDot(step: step),
              if (!last) ...[
                const SizedBox(height: 4),
                Container(
                  width: 2,
                  height: 38,
                  color: step.done ? AppColors.orange : AppColors.border,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                step.title,
                style: AppText.title.copyWith(fontSize: 14),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                step.subtitle,
                style: AppText.small.copyWith(fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          step.time,
          style: AppText.small.copyWith(
            fontSize: 12,
            fontWeight: step.active ? FontWeight.w600 : FontWeight.w500,
            color: step.active ? AppColors.orange : AppColors.muted,
          ),
        ),
      ],
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.step});

  final OrderStep step;

  @override
  Widget build(BuildContext context) {
    if (step.done) {
      return Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: AppColors.orange,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 12, color: Colors.white),
      );
    }
    if (step.active) {
      return Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.orange, width: 2),
        ),
        child: Center(
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.orange,
              shape: BoxShape.circle,
            ),
          ),
        ),
      );
    }
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 2),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = AppColors.mapBg,
    );

    final Paint street = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5;
    for (double x = 0; x <= size.width; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), street);
    }
    for (double y = 0; y <= size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), street);
    }

    final Paint avenue = Paint()
      ..color = Colors.white
      ..strokeWidth = 8;
    for (double x = 0; x <= size.width; x += 96) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), avenue);
    }
    for (double y = 0; y <= size.height; y += 96) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), avenue);
    }

    final Path route = Path()
      ..moveTo(size.width * 0.18, size.height * 0.82)
      ..cubicTo(
        size.width * 0.10,
        size.height * 0.70,
        size.width * 0.48,
        size.height * 0.72,
        size.width * 0.50,
        size.height * 0.58,
      )
      ..cubicTo(
        size.width * 0.52,
        size.height * 0.46,
        size.width * 0.70,
        size.height * 0.52,
        size.width * 0.78,
        size.height * 0.44,
      );

    canvas.drawPath(
      route,
      Paint()
        ..color = AppColors.orange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(
      Offset(size.width * 0.18, size.height * 0.82),
      6,
      Paint()..color = AppColors.ink,
    );

    final Offset end = Offset(size.width * 0.78, size.height * 0.44);
    canvas.drawCircle(end, 11, Paint()..color = Colors.white);
    canvas.drawCircle(end, 8, Paint()..color = AppColors.orange);

    final metric = route.computeMetrics().first;
    final Offset rider = metric.getTangentForOffset(metric.length * 0.45)!.position;
    canvas.drawCircle(rider, 23, Paint()..color = Colors.white);
    canvas.drawCircle(rider, 20, Paint()..color = AppColors.orange);

    final IconData scooter = Icons.two_wheeler_rounded;
    final TextPainter glyph = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(scooter.codePoint),
        style: TextStyle(
          fontFamily: scooter.fontFamily,
          fontSize: 22,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    glyph.paint(canvas, rider - Offset(glyph.width / 2, glyph.height / 2));
  }

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) => false;
}
