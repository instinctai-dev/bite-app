import 'dart:async';

import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../ui/bite_ui.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key, this.order});

  final OrderRecord? order;

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 10), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  String _hm(DateTime d) {
    final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
    return '$h:${d.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    final r = o == null ? null : catalog.byName(o.restaurant);
    final totalMin = (r?.minutes ?? 25).toDouble();
    final placed = o?.placedAt ?? DateTime.now().subtract(Duration(minutes: (totalMin * 0.6).round()));
    final elapsed = DateTime.now().difference(placed).inSeconds / 60.0;
    final progress = (elapsed / totalMin).clamp(0.0, 1.0);
    final stage = progress >= 1 ? 3 : (progress >= 0.4 ? 2 : (progress >= 0.35 ? 1 : 0));
    final left = (totalMin - elapsed).ceil().clamp(0, 999);
    final eta = placed.add(Duration(minutes: totalMin.round()));
    final name = o?.restaurant ?? 'Burger Barn';
    final steps = [
      OrderStep('Order confirmed', '$name · ${_hm(placed)}', _hm(placed), done: true),
      OrderStep('Food ready', stage >= 1 ? 'Packed and handed to Omar' : 'Kitchen is preparing your food', stage >= 1 ? _hm(placed.add(Duration(minutes: (totalMin * 0.35).round()))) : '...', done: stage >= 1, active: stage == 0),
      OrderStep('On the way', stage >= 2 ? '$left min left' : 'Waiting for pickup', stage == 2 ? 'now' : (stage > 2 ? _hm(placed.add(Duration(minutes: (totalMin * 0.4).round()))) : '...'), done: stage >= 3, active: stage == 2 || stage == 1),
      OrderStep('Delivered', stage >= 3 ? 'Enjoy your meal!' : 'Estimated ${_hm(eta)}', _hm(eta), done: stage >= 3),
    ];
    final status = ['PREPARING', 'READY FOR PICKUP', 'ON THE WAY', 'DELIVERED'][stage];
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
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            child: const Icon(Icons.close_rounded, color: AppColors.ink),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _ArrivalCard(orderId: o?.id ?? 4821, status: status, minutes: left, progress: 0.08 + 0.92 * progress, delivered: stage >= 3),
                      ],
                    ),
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
                              for (int i = 0; i < steps.length; i++) ...[
                                _TimelineStep(step: steps[i], last: i == steps.length - 1),
                                if (i < steps.length - 1) const SizedBox(height: 12),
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
  const _ArrivalCard({required this.orderId, required this.status, required this.minutes, required this.progress, required this.delivered});

  final int orderId, minutes;
  final String status;
  final double progress;
  final bool delivered;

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
            'ORDER #$orderId · $status',
            style: AppText.label.copyWith(fontSize: 11, letterSpacing: 1),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: delivered ? 'Delivered ' : 'Arriving in ',
                  style: AppText.h2.copyWith(fontSize: 24),
                ),
                TextSpan(
                  text: delivered ? '✓' : '$minutes min',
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
                  widthFactor: progress,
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
          decoration: BoxDecoration(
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
        _RoundAction(icon: Icons.call_rounded, color: AppColors.field, iconColor: AppColors.ink, onTap: () => toast(context, 'Voice calls arrive with live dispatch. Use chat for now.')),
        const SizedBox(width: 8),
        _RoundAction(icon: Icons.chat_bubble_rounded, color: AppColors.orange, iconColor: Colors.white, onTap: () => _openChat(context)),
      ],
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  final VoidCallback onTap;

  final IconData icon;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: iconColor),
      ),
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
        decoration: BoxDecoration(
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
            decoration: BoxDecoration(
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

void _openChat(BuildContext context) {
  final sent = <String>[];
  showBiteSheet<void>(
    context,
    title: 'Chat with Omar',
    child: StatefulBuilder(builder: (c, set) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Quick messages', style: AppText.small),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final m in ['I am at the gate', 'Please leave it at the door', 'Please call me when you arrive', 'Thank you!'])
            ActionChip(label: Text(m), backgroundColor: Colors.white, side: const BorderSide(color: AppColors.border), onPressed: () => set(() => sent.add(m))),
        ]),
        const SizedBox(height: 14),
        for (final m in sent) ...[
          Align(alignment: Alignment.centerRight, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: BoxDecoration(color: AppColors.orange, borderRadius: BorderRadius.circular(14)), child: Text(m, style: AppText.body.copyWith(color: Colors.white)))),
          const SizedBox(height: 6),
          Align(alignment: Alignment.centerLeft, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: BoxDecoration(color: AppColors.field, borderRadius: BorderRadius.circular(14)), child: const Text('Got it 👍', style: AppText.body))),
          const SizedBox(height: 10),
        ],
      ]);
    }),
  );
}
