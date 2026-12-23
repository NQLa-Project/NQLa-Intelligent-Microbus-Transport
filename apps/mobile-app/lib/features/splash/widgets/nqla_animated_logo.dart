import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/nq_colors.dart';

/// Vector-painted NQLa microbus + route mark matching `assets/splash/splash_logo.svg`
/// inside the Android 12+ 288dp splash icon coordinate space (`viewBox="-66 -64 400 400"`).
///
/// At default zeroed animation values, this renders pixel-identically to the
/// static Layer 1 native splash icon for a zero-jump handoff.
class NqlaAnimatedLogo extends StatelessWidget {
  const NqlaAnimatedLogo({
    super.key,
    required this.cruisePhase,
    required this.headlightGlow,
    required this.routeTrackFade,
    required this.routeSweep,
    required this.pinPop,
    required this.rippleProgress,
    this.ambientRipple = 0.0,
    this.size = 288.0,
  });

  /// 0..1 progress through the microbus's gentle buoyant glide along the route.
  final double cruisePhase;

  /// 0..1 intensity of the warm headlight ignition flash.
  final double headlightGlow;

  /// 0..1 blend from full static route (0) to dimmed track + live sweep (1).
  final double routeTrackFade;

  /// 0..1 progress of the glowing gradient route trace drawing left-to-right.
  final double routeSweep;

  /// 0..1 progress of the amber destination dot elastic pop when the trace arrives.
  final double pinPop;

  /// 0..1 progress of the primary radar rings radiating from the destination dot.
  final double rippleProgress;

  /// 0..1 looping subtle radar ripple shown while waiting on async startup work.
  final double ambientRipple;

  /// Matches Android 12+ `windowSplashScreenAnimatedIcon` box size (288dp).
  final double size;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _NqlaLogoPainter(
            brightness: brightness,
            cruisePhase: cruisePhase,
            headlightGlow: headlightGlow,
            routeTrackFade: routeTrackFade,
            routeSweep: routeSweep,
            pinPop: pinPop,
            rippleProgress: rippleProgress,
            ambientRipple: ambientRipple,
          ),
        ),
      ),
    );
  }
}

class _NqlaLogoPainter extends CustomPainter {
  _NqlaLogoPainter({
    required this.brightness,
    required this.cruisePhase,
    required this.headlightGlow,
    required this.routeTrackFade,
    required this.routeSweep,
    required this.pinPop,
    required this.rippleProgress,
    required this.ambientRipple,
  });

  final Brightness brightness;
  final double cruisePhase;
  final double headlightGlow;
  final double routeTrackFade;
  final double routeSweep;
  final double pinPop;
  final double rippleProgress;
  final double ambientRipple;

  // Exact SVG geometry from assets/splash/splash_logo.svg
  static final Path _cabPath = Path()
    ..moveTo(62, 159)
    ..lineTo(62, 87)
    ..cubicTo(62, 69, 75, 56, 93, 56)
    ..lineTo(163, 56)
    ..cubicTo(181, 56, 194, 69, 194, 87)
    ..lineTo(194, 159);

  static final Path _windshieldPath = Path()
    ..moveTo(66, 112)
    ..lineTo(190, 112)
    ..moveTo(81, 77)
    ..lineTo(81, 112)
    ..moveTo(175, 77)
    ..lineTo(175, 112);

  static final Path _bumperPath = Path()
    ..moveTo(72, 158)
    ..lineTo(72, 170)
    ..cubicTo(72, 181, 81, 190, 92, 190)
    ..lineTo(164, 190)
    ..cubicTo(175, 190, 184, 181, 184, 170)
    ..lineTo(184, 158);

  static final Path _routePath = Path()
    ..moveTo(54, 213)
    ..cubicTo(76, 198, 93, 198, 111, 213)
    ..cubicTo(129, 228, 146, 228, 164, 213)
    ..cubicTo(179, 200, 192, 198, 206, 205);

  static final ui.PathMetric _routeMetric = _routePath.computeMetrics().first;

  static const Offset _leftHeadlight = Offset(95, 158);
  static const Offset _rightHeadlight = Offset(161, 158);
  static const Offset _pinCenter = Offset(205, 205);
  static const Offset _busPivot = Offset(128, 132);

  @override
  void paint(Canvas canvas, Size size) {
    final accentColor = NqColors.splashAccent(brightness);

    canvas.save();
    // Exact viewBox="-66 -64 400 400" transform matching splash_logo_android12.png
    canvas.scale(size.width / 400.0, size.height / 400.0);
    canvas.translate(66.0, 64.0);

    _paintRoute(canvas, accentColor);
    _paintDestinationPin(canvas, accentColor);
    _paintMicrobus(canvas);

    canvas.restore();
  }

  void _paintRoute(Canvas canvas, Color accentColor) {
    final routeGradient = ui.Gradient.linear(
      const Offset(56, 190),
      const Offset(211, 202),
      <Color>[NqColors.primarySoft, accentColor],
    );

    // Keep the full route track smoothly visible from frame 0, dimming into a
    // subtle guide while the live sweep traces across it.
    final trackOpacity = ui.lerpDouble(1.0, 0.34, routeTrackFade)!;
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..shader = ui.Gradient.linear(
        const Offset(56, 190),
        const Offset(211, 202),
        <Color>[
          NqColors.primarySoft.withValues(alpha: trackOpacity),
          accentColor.withValues(alpha: trackOpacity),
        ],
      );
    canvas.drawPath(_routePath, basePaint);

    if (routeSweep <= 0.001) return;

    final sweepLength = _routeMetric.length * routeSweep.clamp(0.0, 1.0);
    final sweptPath = _routeMetric.extractPath(0, sweepLength);

    // Bright active route ribbon
    final activePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..shader = routeGradient;
    canvas.drawPath(sweptPath, activePaint);

    // Traveling light-head along the tip while tracing
    if (routeSweep < 0.99) {
      final tip = _routeMetric.getTangentForOffset(sweepLength)?.position;
      if (tip != null) {
        final fadeEdge = math.sin(routeSweep * math.pi).clamp(0.0, 1.0);
        final glowPaint = Paint()
          ..color = NqColors.accentSoft.withValues(alpha: 0.78 * fadeEdge)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);
        canvas.drawCircle(tip, 8.5, glowPaint);

        final corePaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.92 * fadeEdge);
        canvas.drawCircle(tip, 4.2, corePaint);
      }
    }
  }

  void _paintDestinationPin(Canvas canvas, Color accentColor) {
    // Primary concentric radar ripples on arrival
    if (rippleProgress > 0.001 && rippleProgress < 0.999) {
      _drawRippleRing(canvas, accentColor, rippleProgress, maxRadius: 34);
      final secondRing = ((rippleProgress - 0.22) / 0.78).clamp(0.0, 1.0);
      if (secondRing > 0.001) {
        _drawRippleRing(canvas, Colors.white, secondRing, maxRadius: 26);
      }
    }

    // Subtle looping ambient ripple if async startup is still running
    if (ambientRipple > 0.001 && ambientRipple < 0.999) {
      _drawRippleRing(
        canvas,
        accentColor,
        ambientRipple,
        maxRadius: 28,
        baseAlpha: 0.45,
      );
    }

    // Smooth pop scale: 1.0 -> 1.32 -> 1.0
    final pinScale = 1.0 + 0.32 * math.sin(pinPop * math.pi);

    canvas.save();
    canvas.translate(_pinCenter.dx, _pinCenter.dy);
    canvas.scale(pinScale);

    if (pinPop > 0.01) {
      final auraAlpha = 0.50 * math.sin(pinPop * math.pi);
      canvas.drawCircle(
        Offset.zero,
        14,
        Paint()
          ..color = accentColor.withValues(alpha: auraAlpha)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
      );
    }

    canvas.drawCircle(Offset.zero, 9, Paint()..color = accentColor);
    canvas.drawCircle(
      Offset.zero,
      9,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
    canvas.restore();
  }

  void _drawRippleRing(
    Canvas canvas,
    Color color,
    double progress, {
    required double maxRadius,
    double baseAlpha = 0.65,
  }) {
    final eased = Curves.easeOutCubic.transform(progress);
    final radius = ui.lerpDouble(9, maxRadius, eased)!;
    final alpha = ((1.0 - eased) * baseAlpha).clamp(0.0, 1.0);
    final stroke = ui.lerpDouble(3.8, 1.0, eased)!;
    canvas.drawCircle(
      _pinCenter,
      radius,
      Paint()
        ..color = color.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
  }

  void _paintMicrobus(Canvas canvas) {
    // Smooth buoyant Corniche road glide that starts and ends cleanly at 0.
    final envelope = math.sin(cruisePhase * math.pi);
    final bobY = -5.5 * math.sin(cruisePhase * 2 * math.pi) * envelope;
    final tiltRad = 0.032 * math.sin(cruisePhase * 2 * math.pi) * envelope;

    canvas.save();
    canvas.translate(_busPivot.dx, _busPivot.dy + bobY);
    canvas.rotate(tiltRad);
    canvas.translate(-_busPivot.dx, -_busPivot.dy);

    final bodyStroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 13
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final windshieldStroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(_cabPath, bodyStroke);
    canvas.drawPath(_windshieldPath, windshieldStroke);
    canvas.drawPath(_bumperPath, bodyStroke);

    // Headlights: warm amber-cream glow halo on startup ignition
    if (headlightGlow > 0.01) {
      final haloPaint = Paint()
        ..color = NqColors.accent.withValues(alpha: 0.75 * headlightGlow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
      canvas.drawCircle(_leftHeadlight, 17, haloPaint);
      canvas.drawCircle(_rightHeadlight, 17, haloPaint);
    }

    final headlightColor = Color.lerp(
      NqColors.primarySoft,
      const Color(0xFFFFE4A8),
      headlightGlow,
    )!;
    final headlightPaint = Paint()..color = headlightColor;
    canvas.drawCircle(_leftHeadlight, 9, headlightPaint);
    canvas.drawCircle(_rightHeadlight, 9, headlightPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_NqlaLogoPainter oldDelegate) =>
      oldDelegate.brightness != brightness ||
      oldDelegate.cruisePhase != cruisePhase ||
      oldDelegate.headlightGlow != headlightGlow ||
      oldDelegate.routeTrackFade != routeTrackFade ||
      oldDelegate.routeSweep != routeSweep ||
      oldDelegate.pinPop != pinPop ||
      oldDelegate.rippleProgress != rippleProgress ||
      oldDelegate.ambientRipple != ambientRipple;
}
