import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/silk_background.dart';

class PanicButtonScreen extends StatefulWidget {
  const PanicButtonScreen({
    required this.onBack,
    required this.onSignalSent,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onSignalSent;

  @override
  State<PanicButtonScreen> createState() => _PanicButtonScreenState();
}

class _PanicButtonScreenState extends State<PanicButtonScreen>
    with TickerProviderStateMixin {
  late final AnimationController _pulseCtrl;
  late final AnimationController _holdCtrl;

  bool _signalSent = false;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);

    _holdCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _triggerEmergency();
        }
      });
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _holdCtrl.dispose();
    super.dispose();
  }

  void _triggerEmergency() {
    HapticFeedback.heavyImpact();
    _holdCtrl.reset();
    widget.onSignalSent();
    setState(() => _signalSent = true);
  }

  void _openGuideBook() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.navyMid,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0x66FFFFFF),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Guide Book Smart Panic Button',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '1. Tekan atau tahan tombol lonceng saat berada dalam situasi perundungan darurat.\n\n'
              '2. Sinyal SOS akan langsung dikirimkan ke tim BK / keamanan sekolah beserta waktu kejadian.\n\n'
              '3. V2 Roadmap: Mendukung pemicu diam-diam langsung dari Smartwatch via Bluetooth Low Energy.',
              style: TextStyle(
                color: Color(0xFFE2E8F0),
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Mengerti'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 22),
        child: Column(
          children: [
            Row(
              children: [
                CircleBackButton(onTap: widget.onBack),
                const Expanded(
                  child: Text(
                    'Panic Button',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
            const Spacer(),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              transitionBuilder: (child, anim) => ScaleTransition(
                scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: _signalSent
                  ? _SentSuccessCard(
                      key: const ValueKey('sent'),
                      onOk: () {
                        HapticFeedback.selectionClick();
                        setState(() => _signalSent = false);
                      },
                    )
                  : Column(
                      key: const ValueKey('idle'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: _triggerEmergency,
                          onLongPressStart: (_) {
                            HapticFeedback.mediumImpact();
                            _holdCtrl.forward(from: 0);
                          },
                          onLongPressEnd: (_) {
                            if (_holdCtrl.isAnimating) {
                              _holdCtrl.reverse();
                            }
                          },
                          child: AnimatedBuilder(
                            animation: Listenable.merge([_pulseCtrl, _holdCtrl]),
                            builder: (_, __) {
                              final glow = 10 + (_pulseCtrl.value * 14);
                              final holding = _holdCtrl.value > 0.01;
                              return SizedBox(
                                width: 196,
                                height: 196,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: 184,
                                      height: 184,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: const RadialGradient(
                                          colors: [
                                            Color(0xFF13294E),
                                            Color(0xFF07142B),
                                          ],
                                        ),
                                        border: Border.all(
                                          color: holding
                                              ? AppTheme.alertRed
                                              : const Color(0x9993C5FD),
                                          width: 2.2,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: holding
                                                ? const Color(0xAAFF2E2E)
                                                : const Color(0x553B82F6),
                                            blurRadius: glow,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 146,
                                      height: 146,
                                      child: CircularProgressIndicator(
                                        value: holding ? _holdCtrl.value : 1.0,
                                        strokeWidth: 4.0,
                                        color: holding
                                            ? AppTheme.alertRed
                                            : const Color(0xFFE0F2FE),
                                        backgroundColor: const Color(0x33FFFFFF),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.notifications_rounded,
                                      color: Color(0xFFE5E7EB),
                                      size: 74,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 28),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 38,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xCC112545),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0x3393C5FD)),
                          ),
                          child: const Text(
                            'Press Or Hold\nthe Button',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              height: 1.25,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
            const Spacer(),
            InteractiveScale(
              onTap: _openGuideBook,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xD90E2242),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0x4460A5FA)),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.menu_book_rounded,
                      color: Color(0xFFE2E8F0),
                      size: 26,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Petunjuk Penggunaan',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Guide Book untuk penggunaan smart panic button',
                            style: TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SentSuccessCard extends StatelessWidget {
  const _SentSuccessCard({required this.onOk, super.key});

  final VoidCallback onOk;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SirenIcon(size: 62, showRays: true),
          const SizedBox(height: 12),
          const Text(
            'Sinyal Terkirim!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Terima Kasih, Laporan anda\nsudah berhasil dikirim',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 15,
              color: Color(0xFF1E293B),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 16),
          InteractiveScale(
            onTap: onOk,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF091326),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                'ok',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
