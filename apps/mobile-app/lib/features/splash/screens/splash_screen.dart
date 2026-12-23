import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/nq_colors.dart';
import '../widgets/nqla_animated_logo.dart';

/// Layer 2 animated splash screen that continues seamlessly from the Layer 1
/// static native splash (`flutter_native_splash`) with zero frame-0 jump.
///
/// Runs the intro choreography concurrently with [onInitialize] (e.g. token
/// hydration, config fetch, or permission checks) and calls [onComplete] once
/// both are ready.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onComplete,
    this.onInitialize,
    this.introDuration = const Duration(milliseconds: 1750),
  });

  /// Called once both the intro animation and [onInitialize] have completed.
  final VoidCallback onComplete;

  /// Optional real startup work executed in parallel with the splash animation.
  final Future<void> Function()? onInitialize;

  /// Total duration of the intro choreography before handing off to the app.
  final Duration introDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _ambientPulseController;

  bool _started = false;
  bool _completed = false;
  bool _reducedMotion = false;

  // Derived choreography curves
  late final Animation<double> _glow;
  late final Animation<double> _lift;
  late final Animation<double> _cruisePhase;
  late final Animation<double> _routeTrackFade;
  late final Animation<double> _routeSweep;
  late final Animation<double> _pinPop;
  late final Animation<double> _ripple;
  late final Animation<double> _wordmark;
  late final Animation<double> _tagline;
  late final Animation<double> _footer;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: widget.introDuration,
    );

    // 1800ms live-ETA dot pulse from DESIGN.md Motion spec
    _ambientPulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _glow = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.00, 0.42, curve: Curves.easeOutCubic),
    );
    _lift = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.04, 0.46, curve: Curves.easeOutCubic),
    );
    _cruisePhase = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.06, 0.68, curve: Curves.easeInOutSine),
    );
    _routeTrackFade = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.02, 0.16, curve: Curves.easeOut),
    );
    _routeSweep = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.08, 0.60, curve: Curves.easeInOutCubic),
    );
    _pinPop = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.54, 0.74, curve: Curves.easeOut),
    );
    _ripple = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.56, 0.96),
    );
    _wordmark = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.28, 0.64, curve: Curves.easeOutCubic),
    );
    _tagline = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.42, 0.76, curve: Curves.easeOutCubic),
    );
    _footer = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.52, 0.84, curve: Curves.easeOutCubic),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _reducedMotion = MediaQuery.disableAnimationsOf(context);
      // Wait until the first Flutter frame (identical to the native Layer 1
      // splash) has actually painted before starting the intro ticker. Without
      // this, slow cold starts burn through the animation duration while the
      // OS splash is still dismissing.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          unawaited(_runStartupSequence());
        }
      });
    }
  }

  Future<void> _runStartupSequence() async {
    final initFuture = (widget.onInitialize?.call() ?? Future<void>.value())
        .catchError((Object _) {});

    var initDone = false;
    unawaited(initFuture.whenComplete(() => initDone = true));

    if (_reducedMotion) {
      _introController.value = 1.0;
      await Future.wait<void>(<Future<void>>[
        initFuture,
        Future<void>.delayed(const Duration(milliseconds: 450)),
      ]);
    } else {
      // One short settle beat after frame 0 so cold-start frame jank doesn't
      // clip the opening milliseconds of the choreography.
      await Future<void>.delayed(const Duration(milliseconds: 80));
      if (!mounted) return;
      await _introController.forward();
      if (!initDone && mounted) {
        unawaited(_ambientPulseController.repeat());
        await initFuture;
      }
    }

    if (mounted && !_completed) {
      _completed = true;
      widget.onComplete();
    }
  }

  double _headlightFlash(double t) {
    // Two friendly warm blinks as the microbus "starts its engine".
    if (t >= 0.08 && t <= 0.24) {
      return math.sin(((t - 0.08) / 0.16) * math.pi);
    }
    if (t >= 0.28 && t <= 0.46) {
      return 0.85 * math.sin(((t - 0.28) / 0.18) * math.pi);
    }
    return 0.0;
  }

  @override
  void dispose() {
    _introController.dispose();
    _ambientPulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final bgColor = NqColors.splashBackground(brightness);
    final glowColor = NqColors.splashGlow(brightness);
    final accentColor = NqColors.splashAccent(brightness);

    const overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: bgColor,
          body: AnimatedBuilder(
            animation: Listenable.merge(<Listenable>[
              _introController,
              _ambientPulseController,
            ]),
            builder: (context, _) {
              final t = _introController.value;
              final liftY = -56.0 * _lift.value;
              final glowOpacity = _glow.value;

              return Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  // Atmospheric coastal blue radial depth blooming from the
                  // flat Layer 1 native splash color.
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.14),
                          radius: 0.95,
                          colors: <Color>[
                            glowColor.withValues(alpha: 0.28 * glowOpacity),
                            bgColor.withValues(alpha: 0.0),
                            NqColors.primaryDeep.withValues(
                              alpha:
                                  (brightness == Brightness.dark ? 0.35 : 0.22) *
                                      glowOpacity,
                            ),
                          ],
                          stops: const <double>[0.0, 0.56, 1.0],
                        ),
                      ),
                    ),
                  ),

                  // Microbus + route mark centered at exact screen center on
                  // frame 0 (matching Android 12+ 288dp icon bounds).
                  Center(
                    child: Transform.translate(
                      offset: Offset(0, liftY),
                      child: NqlaAnimatedLogo(
                        cruisePhase: _reducedMotion ? 0.0 : _cruisePhase.value,
                        headlightGlow: _reducedMotion ? 0.0 : _headlightFlash(t),
                        routeTrackFade: _reducedMotion ? 0.0 : _routeTrackFade.value,
                        routeSweep: _reducedMotion ? 1.0 : _routeSweep.value,
                        pinPop: _reducedMotion ? 0.0 : _pinPop.value,
                        rippleProgress: _reducedMotion ? 0.0 : _ripple.value,
                        ambientRipple:
                            _reducedMotion ? 0.0 : _ambientPulseController.value,
                      ),
                    ),
                  ),

                  // Brand wordmark + tagline revealed directly beneath the lifted mark.
                  Center(
                    child: Transform.translate(
                      offset: const Offset(0, 82),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Opacity(
                            opacity: _wordmark.value,
                            child: Transform.translate(
                              offset: Offset(0, 16 * (1 - _wordmark.value)),
                              child: const Text(
                                'نقلة',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: NqColors.onPrimary,
                                  fontSize: 44,
                                  fontWeight: FontWeight.w700,
                                  height: 1.35,
                                  letterSpacing: 0,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Opacity(
                            opacity: _tagline.value,
                            child: Transform.translate(
                              offset: Offset(0, 10 * (1 - _tagline.value)),
                              child: const Text(
                                'الميكروباص أسهل في إسكندرية',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: NqColors.primarySoft,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  height: 1.5,
                                  letterSpacing: 0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Subtle Alexandria city footer anchored above the gesture bar.
                  SafeArea(
                    top: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Opacity(
                          opacity: _footer.value,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: accentColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'الإسكندرية · مصر',
                                style: TextStyle(
                                  color: NqColors.primarySoft.withValues(
                                    alpha: 0.85,
                                  ),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                  letterSpacing: 0,
                                ),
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
        ),
      ),
    );
  }
}
